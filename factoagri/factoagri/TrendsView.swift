//
//  TrendsView.swift
//  factoagri
//
//  Created by Nishanth S Shastry on 20/05/25.
//

import SwiftUI
import AVFoundation
import Charts

struct CropProduction: Identifiable, Codable, Hashable {
    let id = UUID()
    let country: String
    let crop: String
    let decade: String
    let production: Double
}

struct TrendsView: View {
    @State private var allData: [CropProduction] = []
    @State private var selectedCountry: String = ""
    @State private var selectedCrop: String = ""
    @State private var highlightedDecade: String?
    @State private var showInfoAlert = false

    var filteredData: [CropProduction] {
        allData
            .filter { $0.country == selectedCountry && $0.crop == selectedCrop }
            .sorted { $0.decade < $1.decade }
    }

    var countries: [String] {
        Array(Set(allData.map { $0.country })).sorted()
    }

    var crops: [String] {
        Array(Set(allData.filter { $0.country == selectedCountry }.map { $0.crop })).sorted()
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                HStack {
                    Spacer()

                    VStack(spacing: 4) {
                        Text("Visualise Crops")
                            .font(.title2)
                            .bold()

                        HStack(spacing: 20) {
                            Button {
                                showInfoAlert = true
                            } label: {
                                Image(systemName: "info.circle")
                            }

                            Button {
                                speakText("Decade-wise visualisations of farming trends based on country and crop selection.")
                            } label: {
                                Image(systemName: "speaker.wave.2.fill")
                            }
                        }
                        .font(.title3)
                    }

                    Spacer()
                }
                .alert("About", isPresented: $showInfoAlert) {
                    Button("OK", role: .cancel) { }
                } message: {
                    Text("Decade-wise visualisations of farming trends based on country and crop selection.")
                }

                pickerSection

                if !filteredData.isEmpty {
                    barChartView
                    lineChartView
                    pieChartView
                } else {
                    Text("No data available")
                        .foregroundColor(.secondary)
                        .padding()
                }
            }
            .padding(.top)
            .onAppear {
                loadCropTrends()
            }
        }
    }
    
    
    let synthesizer = AVSpeechSynthesizer()

    func configureAudioSession() {
        do {
            let session = AVAudioSession.sharedInstance()
            try session.setCategory(.playback, mode: .spokenAudio, options: [.duckOthers])
            try session.setActive(true)
        } catch {
            print("Audio session setup failed: \(error)")
        }
    }

    func speakText(_ text: String) {
        configureAudioSession()

        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }

        let utterance = AVSpeechUtterance(string: text)
        utterance.rate = 0.5

        // Preferred voice (Samantha - compact version works on both device and simulator)
        if let preferredVoice = AVSpeechSynthesisVoice(identifier: "com.apple.ttsbundle.Samantha-compact") {
            utterance.voice = preferredVoice
        } else {
            // Fallback to any available en-US voice
            utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        }

        synthesizer.speak(utterance)
    }

    private var pickerSection: some View {
        HStack(spacing: 12) {
            // Country Picker
            Picker(selection: $selectedCountry, label: Text("")) {
                ForEach(countries, id: \.self) { country in
                    Text(country)
                        .lineLimit(1)
                        .truncationMode(.tail)
                        .tag(country)
                }
            }
            .labelsHidden()
            .frame(width: 200)
            .onChange(of: selectedCountry) { _ in
                if !crops.contains(selectedCrop) {
                    selectedCrop = crops.first ?? ""
                }
            }

            // Crop Picker
            Picker(selection: $selectedCrop, label: Text("")) {
                ForEach(crops, id: \.self) { crop in
                    Text(crop)
                        .lineLimit(1)
                        .truncationMode(.tail)
                        .tag(crop)
                }
            }
            .labelsHidden()
            .frame(width: 180)
        }
        .padding(.horizontal)
    }

    private var barChartView: some View {
        Chart(filteredData) { item in
            BarMark(
                x: .value("Decade", item.decade),
                y: .value("Production", item.production)
            )
            .foregroundStyle(item.decade == highlightedDecade ? .orange : .blue)
            .annotation(position: .top) {
                if item.decade == highlightedDecade {
                    Text("\(Int(item.production))")
                        .font(.caption)
                        .bold()
                        .foregroundColor(.orange)
                }
            }
        }
        .chartYScale(domain: .automatic(includesZero: true))
        .chartOverlay { proxy in
            GeometryReader { geometry in
                Color.clear
                    .contentShape(Rectangle())
                    .gesture(
                        DragGesture(minimumDistance: 0)
                            .onEnded { value in
                                let location = value.location
                                if let selected: String = proxy.value(atX: location.x, as: String.self) {
                                    highlightedDecade = selected
                                }
                            }
                    )
            }
        }
        .frame(height: 200)
        .padding(.horizontal)
    }

    private var lineChartView: some View {
        Chart {
            ForEach(filteredData) { item in
                LineMark(
                    x: .value("Decade", item.decade),
                    y: .value("Production", item.production)
                )
                .symbol(Circle())
                .interpolationMethod(.catmullRom)
                .foregroundStyle(.green.gradient)
            }
        }
        .frame(height: 200)
        .padding(.horizontal)
    }

    private var pieChartView: some View {
        Chart {
            ForEach(filteredData) { item in
                SectorMark(
                    angle: .value("Production", item.production),
                    innerRadius: .ratio(0.5)
                )
                .foregroundStyle(by: .value("Decade", item.decade))
            }
        }
        .frame(height: 250)
        .padding(.horizontal)
    }

    func loadCropTrends() {
        guard let url = Bundle.main.url(forResource: "crop_trends_from_faostat", withExtension: "json") else {
            print("crop_trends_from_faostat.json not found.")
            return
        }

        do {
            let data = try Data(contentsOf: url)
            let decoded = try JSONDecoder().decode([CropProduction].self, from: data)
            self.allData = decoded

            if let first = decoded.first {
                self.selectedCountry = first.country
                self.selectedCrop = first.crop
            }
        } catch {
            print("Failed to load crop trends: \(error.localizedDescription)")
        }
    }
}

#Preview {
    TrendsView()
}
