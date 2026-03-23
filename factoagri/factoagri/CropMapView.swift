//
//  CropMapView.swift
//  factoagri
//
//  Created by Nishanth S Shastry on 20/05/25.
//

import SwiftUI
import MapKit

struct SoilCropZone: Identifiable {
    let id = UUID()
    let country: String
    let latitude: Double
    let longitude: Double
    let soilType: String
    let crops: String

    var coordinate: CLLocationCoordinate2D {
        CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }

    var soilColor: Color {
        switch soilType.lowercased() {
        case "clay": return .brown.opacity(0.4)
        case "sandy": return .yellow.opacity(0.4)
        case "loamy": return .green.opacity(0.4)
        case "silty": return .gray.opacity(0.4)
        case "peaty": return .purple.opacity(0.4)
        case "chalky": return .blue.opacity(0.4)
        case "saline": return .orange.opacity(0.4)
        default: return .green.opacity(0.3)
        }
    }
}

struct CropMapView: View {
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 20.0, longitude: 0.0),
        span: MKCoordinateSpan(latitudeDelta: 60, longitudeDelta: 100)
    )

    @State private var zones: [SoilCropZone] = []
    @State private var selectedZone: SoilCropZone?

    var body: some View {
        VStack(spacing: 0) {
            Text("Crop Map")
                .font(.title2)
                .bold()
                .padding()

            Map(coordinateRegion: $region, annotationItems: zones) { zone in
                MapAnnotation(coordinate: zone.coordinate) {
                    VStack(spacing: 4) {
                        Text(zone.country)
                            .font(.caption2)
                            .padding(4)
                            .background(Color.white.opacity(0.8))
                            .cornerRadius(5)

                        Circle()
                            .fill(zone.soilColor)
                            .frame(width: 80, height: 80)
                            .onTapGesture {
                                selectedZone = zone
                            }
                    }
                }
            }
            .frame(maxHeight: .infinity)
        }
        .edgesIgnoringSafeArea(.bottom)
        .onAppear {
            loadSoilZones()
        }
        .alert(item: $selectedZone) { zone in
            Alert(
                title: Text("\(zone.soilType) Soil in \(zone.country)"),
                message: Text("Crops: \(zone.crops)"),
                dismissButton: .default(Text("OK"))
            )
        }
    }

    func loadSoilZones() {
        zones = soilTypes.flatMap { soil in
            soil.countryCrops.compactMap { crop in
                guard let coord = stateCoordinates[crop.locationKey] else {
                    print("Missing coordinates for \(crop.locationKey)")
                    return nil
                }
                return SoilCropZone(
                    country: crop.locationKey,
                    latitude: coord.latitude,
                    longitude: coord.longitude,
                    soilType: soil.name,
                    crops: crop.crops
                )
            }
        }
    }
}

let stateCoordinates: [String: CLLocationCoordinate2D] = [
    // Clay Soil
    "Punjab, India": CLLocationCoordinate2D(latitude: 31.1, longitude: 75.4),
    "Texas, USA": CLLocationCoordinate2D(latitude: 31.0, longitude: -99.9),
    "Sao Paulo, Brazil": CLLocationCoordinate2D(latitude: -23.5, longitude: -46.6),
    "Hunan, China": CLLocationCoordinate2D(latitude: 27.8, longitude: 111.6),
    "Lagos, Nigeria": CLLocationCoordinate2D(latitude: 6.5, longitude: 3.4),

    // Sandy Soil
    "Aswan, Egypt": CLLocationCoordinate2D(latitude: 24.1, longitude: 32.9),
    "Western Australia, Australia": CLLocationCoordinate2D(latitude: -25.0, longitude: 121.0),
    "North Kordofan, Sudan": CLLocationCoordinate2D(latitude: 13.0, longitude: 30.5),
    "Sonora, Mexico": CLLocationCoordinate2D(latitude: 29.1, longitude: -110.0),
    "Negev, Israel": CLLocationCoordinate2D(latitude: 30.9, longitude: 34.8),

    // Loamy Soil
    "Tamil Nadu, India": CLLocationCoordinate2D(latitude: 11.1, longitude: 78.7),
    "Occitanie, France": CLLocationCoordinate2D(latitude: 43.6, longitude: 3.5),
    "Iowa, USA": CLLocationCoordinate2D(latitude: 42.0, longitude: -93.0),
    "Rift Valley, Kenya": CLLocationCoordinate2D(latitude: -0.5, longitude: 35.6),
    "Davao, Philippines": CLLocationCoordinate2D(latitude: 7.2, longitude: 125.7),

    // Silty Soil
    "Guangdong, China": CLLocationCoordinate2D(latitude: 23.4, longitude: 113.2),
    "Dhaka, Bangladesh": CLLocationCoordinate2D(latitude: 23.8, longitude: 90.4),
    "Mekong Delta, Vietnam": CLLocationCoordinate2D(latitude: 10.0, longitude: 105.8),
    "Chiang Mai, Thailand": CLLocationCoordinate2D(latitude: 18.8, longitude: 98.9),
    "Ayeyarwady, Myanmar": CLLocationCoordinate2D(latitude: 17.0, longitude: 95.0),

    // Peaty Soil
    "Highlands, Scotland": CLLocationCoordinate2D(latitude: 57.5, longitude: -4.4),
    "Connacht, Ireland": CLLocationCoordinate2D(latitude: 53.8, longitude: -9.0),
    "Siberia, Russia": CLLocationCoordinate2D(latitude: 60.0, longitude: 105.0),
    "Nova Scotia, Canada": CLLocationCoordinate2D(latitude: 45.0, longitude: -62.9),
    "Lapland, Finland": CLLocationCoordinate2D(latitude: 68.0, longitude: 27.5),

    // Chalky Soil
    "Wiltshire, UK": CLLocationCoordinate2D(latitude: 51.2, longitude: -1.8),
    "Bavaria, Germany": CLLocationCoordinate2D(latitude: 48.8, longitude: 11.5),
    "Andalusia, Spain": CLLocationCoordinate2D(latitude: 37.5, longitude: -4.5),
    "Tuscany, Italy": CLLocationCoordinate2D(latitude: 43.8, longitude: 11.3),
    "Peloponnese, Greece": CLLocationCoordinate2D(latitude: 37.5, longitude: 22.1),

    // Saline Soil
    "Sindh, Pakistan": CLLocationCoordinate2D(latitude: 26.0, longitude: 68.0),
    "Khuzestan, Iran": CLLocationCoordinate2D(latitude: 31.3, longitude: 48.7),
    "Basra, Iraq": CLLocationCoordinate2D(latitude: 30.5, longitude: 47.8),
    "Karakalpakstan, Uzbekistan": CLLocationCoordinate2D(latitude: 43.6, longitude: 59.0),
    "Mary, Turkmenistan": CLLocationCoordinate2D(latitude: 37.6, longitude: 61.8)
]


#Preview {
    CropMapView()
}
