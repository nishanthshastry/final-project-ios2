//
//  ZoneView.swift
//  factoagri
//
//  Created by Nishanth S Shastry on 20/05/25.
//

import SwiftUI
import MapKit

enum ZoneType: String, Codable {
    case wet
    case arid
}

struct Zone: Identifiable, Codable {
    let id = UUID()
    let name: String
    let country: String
    let state: String
    let latitude: Double
    let longitude: Double
    let type: ZoneType

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}

struct ZoneView: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 20.0, longitude: 0.0),
        span: MKCoordinateSpan(latitudeDelta: 60, longitudeDelta: 100)
    )

    @State private var allZones: [Zone] = []
    @State private var selectedZone: Zone?
    
    @State private var showWet = true
    @State private var showArid = true

    var filteredZones: [Zone] {
        allZones.filter {
            ($0.type == .wet && showWet) || ($0.type == .arid && showArid)
        }
    }

    var body: some View {
        VStack(spacing: 0) {
            Text("Wet and Arid Zones")
                .font(.title2)
                .bold()
                .padding()

            Map(coordinateRegion: $region, annotationItems: filteredZones) { zone in
                MapAnnotation(coordinate: zone.coordinate) {
                    VStack(spacing: 4) {
                        Text(zone.name)
                            .font(.caption2)
                            .padding(4)
                            .background(Color.white.opacity(0.8))
                            .cornerRadius(5)
                        Circle()
                            .fill(zone.type == .wet ? Color.blue.opacity(0.3) : Color.orange.opacity(0.3))
                            .frame(width: 80, height: 80)
                            .onTapGesture {
                                selectedZone = zone
                            }
                    }
                }
            }
            .frame(maxHeight: .infinity)

            VStack(spacing: 10) {
                HStack {
                    Text("Legend:")
                        .bold()
                    Circle().fill(Color.blue).frame(width: 12, height: 12)
                    Text("Wet Zones")
                    Circle().fill(Color.orange).frame(width: 12, height: 12)
                    Text("Arid Zones")
                }

                Toggle("Show Wet Zones", isOn: $showWet)
                    .toggleStyle(SwitchToggleStyle(tint: .blue))
                Toggle("Show Arid Zones", isOn: $showArid)
                    .toggleStyle(SwitchToggleStyle(tint: .orange))
            }
            .padding()
            .background(Color(.systemGray6))
        }
        .edgesIgnoringSafeArea(.bottom)
        .onAppear {
            loadZones()
        }
        .alert(item: $selectedZone) { zone in
            Alert(
                title: Text(zone.name),
                message: Text("""
                Country: \(zone.country)
                State/Region: \(zone.state)
                Type: \(zone.type == .wet ? "Wet" : "Arid") Zone
                Coordinates: \(zone.latitude), \(zone.longitude)
                """),
                dismissButton: .default(Text("OK"))
            )
        }
    }

    func loadZones() {
        guard let url = Bundle.main.url(forResource: "zones", withExtension: "json") else {
            print("zones.json not found")
            return
        }
        do {
            let data = try Data(contentsOf: url)
            allZones = try JSONDecoder().decode([Zone].self, from: data)
        } catch {
            print("Failed to load zones: \(error)")
        }
    }
}

#Preview {
    ZoneView()
}
