//
//  MainTabView.swift
//  factoagri
//
//  Created by Nishanth S Shastry on 20/05/25.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedIndex = 3 // Home default

    private let tabs: [TabItem] = [
        TabItem(icon: "sun.rain.fill", label: "Zones", view: AnyView(ZoneView())),
        TabItem(icon: "leaf.fill", label: "KYS", view: AnyView(KnowYourSoilView())),
        TabItem(icon: "cube.transparent.fill", label: "3D View", view: AnyView(Equipment3DView())),
        TabItem(icon: "house.fill", label: "Home", view: AnyView(HomeView())),
        TabItem(icon: "chart.bar.doc.horizontal", label: "Trends", view: AnyView(TrendsView())),
        TabItem(icon: "map.fill", label: "Map", view: AnyView(CropMapView())),
        TabItem(icon: "function", label: "AgriCal", view: AnyView(AgriCalculatorView()))
    ]

    var body: some View {
        VStack(spacing: 0) {
            // Selected View
            tabs[selectedIndex].view
                .frame(maxWidth: .infinity, maxHeight: .infinity)

            Divider()

            // Custom Tab Bar
            HStack {
                ForEach(0..<tabs.count, id: \.self) { index in
                    Spacer()
                    VStack(spacing: 4) {
                        Image(systemName: tabs[index].icon)
                            .font(.system(size: 20, weight: .regular))
                            .foregroundColor(selectedIndex == index ? .blue : .gray)
                        Text(tabs[index].label)
                            .font(.caption2)
                            .foregroundColor(selectedIndex == index ? .blue : .gray)
                    }
                    .onTapGesture {
                        selectedIndex = index
                    }
                    Spacer()
                }
            }
            .padding()
            .background(Color.white)
        }
        .edgesIgnoringSafeArea(.bottom)
    }
}

#Preview {
    MainTabView()
}
