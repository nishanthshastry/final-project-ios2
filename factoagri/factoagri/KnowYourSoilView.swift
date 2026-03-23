//
//  KnowYourSoilView.swift
//  factoagri
//
//  Created by Nishanth S Shastry on 20/05/25.
//

import SwiftUI
import AVFoundation

struct CountryCrop: Identifiable {
    let id = UUID()
    let country: String
    let state: String
    let crops: String

    var locationKey: String {
        "\(state), \(country)"
    }
}

struct Soil: Identifiable {
    let id = UUID()
    let name: String
    let imageName: String
    let description: String
    let countryCrops: [CountryCrop]
}

class SpeechHelper {
    static let shared = SpeechHelper()
    private let synthesizer = AVSpeechSynthesizer()

    func speak(_ text: String) {
        let utterance = AVSpeechUtterance(string: text)
        utterance.rate = 0.5
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .spokenAudio)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("Audio Session Error: \(error.localizedDescription)")
        }
        synthesizer.speak(utterance)
    }
}

let soilTypes: [Soil] = [
    Soil(
        name: "Clay",
        imageName: "clay",
        description: "Clay soil is dense and heavy, retaining moisture well but draining poorly. It's rich in nutrients, making it suitable for crops like rice and wheat.",
        countryCrops: [
            CountryCrop(country: "India", state: "Punjab", crops: "Rice, Wheat"),
            CountryCrop(country: "USA", state: "Texas", crops: "Soybean, Corn"),
            CountryCrop(country: "Brazil", state: "Sao Paulo", crops: "Sugarcane, Soybean"),
            CountryCrop(country: "China", state: "Hunan", crops: "Rice, Tea"),
            CountryCrop(country: "Nigeria", state: "Lagos", crops: "Cassava, Maize")
        ]
    ),
    Soil(
        name: "Sandy",
        imageName: "sandy",
        description: "Sandy soil has large particles and feels gritty. It drains quickly and needs frequent watering. Suitable for crops like carrots and peanuts.",
        countryCrops: [
            CountryCrop(country: "Egypt", state: "Aswan", crops: "Barley, Wheat"),
            CountryCrop(country: "Australia", state: "Western Australia", crops: "Carrots, Peanuts"),
            CountryCrop(country: "Sudan", state: "North Kordofan", crops: "Millet, Groundnut"),
            CountryCrop(country: "Mexico", state: "Sonora", crops: "Cactus, Papaya"),
            CountryCrop(country: "Israel", state: "Negev", crops: "Tomatoes, Melons")
        ]
    ),
    Soil(
        name: "Loamy",
        imageName: "loamy",
        description: "Loamy soil is a balanced mixture of sand, silt, and clay. It is ideal for most crops due to its fertility and good drainage.",
        countryCrops: [
            CountryCrop(country: "India", state: "Tamil Nadu", crops: "Sugarcane, Cotton"),
            CountryCrop(country: "France", state: "Occitanie", crops: "Wheat, Grapes"),
            CountryCrop(country: "USA", state: "Iowa", crops: "Vegetables, Corn"),
            CountryCrop(country: "Kenya", state: "Rift Valley", crops: "Coffee, Tea"),
            CountryCrop(country: "Philippines", state: "Davao", crops: "Banana, Pineapple")
        ]
    ),
    Soil(
        name: "Silty",
        imageName: "silty",
        description: "Silty soil feels smooth and retains moisture well. It is fertile but may compact easily, making it suitable for crops like rice and vegetables.",
        countryCrops: [
            CountryCrop(country: "China", state: "Guangdong", crops: "Rice, Vegetables"),
            CountryCrop(country: "Bangladesh", state: "Dhaka", crops: "Jute, Rice"),
            CountryCrop(country: "Vietnam", state: "Mekong Delta", crops: "Rice, Sugarcane"),
            CountryCrop(country: "Thailand", state: "Chiang Mai", crops: "Pineapple, Rubber"),
            CountryCrop(country: "Myanmar", state: "Ayeyarwady", crops: "Peas, Groundnut")
        ]
    ),
    Soil(
        name: "Peaty",
        imageName: "peaty",
        description: "Peaty soil is rich in organic matter and retains moisture. It's acidic and good for root crops and berries.",
        countryCrops: [
            CountryCrop(country: "Scotland", state: "Highlands", crops: "Potatoes, Turnips"),
            CountryCrop(country: "Ireland", state: "Connacht", crops: "Carrots, Onions"),
            CountryCrop(country: "Russia", state: "Siberia", crops: "Barley, Rye"),
            CountryCrop(country: "Canada", state: "Nova Scotia", crops: "Blueberries, Cranberries"),
            CountryCrop(country: "Finland", state: "Lapland", crops: "Lettuce, Cabbage")
        ]
    ),
    Soil(
        name: "Chalky",
        imageName: "chalky",
        description: "Chalky soil is alkaline, stony, and drains well. It may need extra nutrients and is suitable for crops like barley and grapes.",
        countryCrops: [
            CountryCrop(country: "UK", state: "Wiltshire", crops: "Barley, Beets"),
            CountryCrop(country: "Germany", state: "Bavaria", crops: "Cabbage, Beans"),
            CountryCrop(country: "Spain", state: "Andalusia", crops: "Grapes, Olives"),
            CountryCrop(country: "Italy", state: "Tuscany", crops: "Tomatoes, Garlic"),
            CountryCrop(country: "Greece", state: "Peloponnese", crops: "Figs, Oregano")
        ]
    ),
    Soil(
        name: "Saline",
        imageName: "saline",
        description: "Saline soil contains high salt content, often hindering plant growth unless treated. Salt-tolerant crops like barley and sorghum are suitable.",
        countryCrops: [
            CountryCrop(country: "Pakistan", state: "Sindh", crops: "Barley, Sorghum"),
            CountryCrop(country: "Iran", state: "Khuzestan", crops: "Wheat, Sorghum"),
            CountryCrop(country: "Iraq", state: "Basra", crops: "Date Palm, Barley"),
            CountryCrop(country: "Uzbekistan", state: "Karakalpakstan", crops: "Melons, Barley"),
            CountryCrop(country: "Turkmenistan", state: "Mary", crops: "Sunflower, Alfalfa")
        ]
    )
]


struct KnowYourSoilView: View {
    var body: some View {
        NavigationView {
            List {
                HStack {
                    Text("Explore different soil types and their crop suitability.")
                        .font(.headline)
                        .multilineTextAlignment(.leading)
                    Spacer()
                    Button(action: {
                        SpeechHelper.shared.speak("Explore different soil types and the crops that grow best in them.")
                    }) {
                        Image(systemName: "speaker.wave.2.fill")
                    }
                }
                .padding(.vertical)

                ForEach(soilTypes) { soil in
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(alignment: .top, spacing: 10) {
                            Image(soil.imageName)
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 80, height: 80)
                                .clipShape(RoundedRectangle(cornerRadius: 8))

                            VStack(alignment: .leading, spacing: 6) {
                                Text(soil.name)
                                    .font(.headline)
                                    .bold()

                                Text(soil.description)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }

                        NavigationLink(destination: SoilDetailView(soil: soil)) {
                            HStack(spacing: 4) {
                                Spacer()
                                Text("Learn More")
                                Image(systemName: "chevron.right")
                            }
                            .font(.subheadline)
                            .foregroundColor(.blue)
                        }
                    }
                    .padding(.vertical, 12)
                }
            }
            .listStyle(PlainListStyle())
            .navigationTitle("Know your Soils")
        }
    }
}

struct SoilDetailView: View {
    let soil: Soil

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text(soil.name)
                        .font(.largeTitle)
                        .bold()
                    Spacer()
                    Button(action: {
                        SpeechHelper.shared.speak("\(soil.name): \(soil.description)")
                    }) {
                        Image(systemName: "speaker.wave.2.fill")
                    }
                }
                .padding(.top)

                HStack(alignment: .top, spacing: 12) {
                    Image(soil.imageName)
                        .resizable()
                        .frame(width: 100, height: 100)
                        .clipShape(RoundedRectangle(cornerRadius: 8))

                    Text(soil.description)
                        .font(.body)
                }

                Divider()

                HStack {
                    Text("Country and Main Crops Grown")
                        .font(.headline)

                    Spacer()

                    Button(action: {
                        var tableSpeech = "This table shows the crops grown in different countries that use \(soil.name) soil. "
                        for item in soil.countryCrops {
                            tableSpeech += "In state of \(item.state), \(item.country), the main crops are \(item.crops). "
                        }
                        SpeechHelper.shared.speak(tableSpeech)
                    }) {
                        Image(systemName: "speaker.wave.2.fill")
                    }
                }
                
                VStack(spacing: 0) {
                    HStack {
                        Text("Country")
                            .bold()
                            .frame(maxWidth: .infinity, alignment: .leading)
                        Text("Main Crops")
                            .bold()
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .padding()
                    .background(Color(.systemGray5))

                    ForEach(Array(soil.countryCrops.enumerated()), id: \.element.id) { index, item in
                        HStack {
                            Text(item.country)
                                .frame(maxWidth: .infinity, alignment: .leading)
                            Text(item.crops)
                                .frame(maxWidth: .infinity, alignment: .leading)
                        }
                        .padding()
                        .background(index % 2 == 0 ? Color(.systemGray6) : Color.white)
                        .onTapGesture {
                            let spokenText = "In \(item.state), \(item.country), the main crops grown are \(item.crops)."
                            SpeechHelper.shared.speak(spokenText)
                        }
                    }
                }
                .cornerRadius(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color(.systemGray4), lineWidth: 1)
                )

                Spacer()
            }
            .padding()
        }
        .navigationTitle(soil.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    KnowYourSoilView()
}
