//
//  AgriCalculatorView.swift
//  factoagri
//
//  Created by Nishanth S Shastry on 20/05/25.
//

import SwiftUI

struct AgriCalculatorView: View {
    @State private var selectedTab = 0 // 0 = Crop Setup, 1 = Harvest

    var body: some View {
        NavigationView {
            VStack {
                Picker("Calculator", selection: $selectedTab) {
                    Text("Crop Setup").tag(0)
                    Text("Harvest").tag(1)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()

                if selectedTab == 0 {
                    CropSetupCalculatorView()
                } else {
                    HarvestCalculatorView()
                }

                Spacer()
            }
            .navigationTitle("Agri Calculator")
        }
    }
}

#Preview {
    AgriCalculatorView()
}
