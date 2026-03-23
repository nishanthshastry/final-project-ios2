//
//  Equipment3DView.swift
//  factoagri
//
//  Created by Nishanth S Shastry on 20/05/25.
//

import SwiftUI

struct Equipment3DView: View {
    @State private var selectedEquipment = "Tractor"

    let equipmentOptions: [String: String] = [
        "Tractor": "A tractor is used to pull or push agricultural machinery.",
        "Plow": "A plow is used to till and prepare the soil.",
        "Recultivator": "Loosens and aerates soil to improve its structure for planting.",
        "FrontLoader": "Tractor attachment for lifting heavy material.",
        "Harvester": "Combine harvesters are used to reap, thresh, and clean grain crops."
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                Text("Farm Equipment Viewer")
                    .font(.title2)
                    .bold()

                Picker("Equipment Picker", selection: $selectedEquipment) {
                    ForEach(equipmentOptions.keys.sorted(), id: \.self) { equipment in
                        Text(equipment).tag(equipment)
                    }
                }
                .pickerStyle(MenuPickerStyle())
                .padding()
                .background(Color.gray.opacity(0.2))
                .cornerRadius(10)

                USDZModelView(modelName: selectedEquipment.lowercased())
                    .frame(height: 400)
                    .cornerRadius(12)
                    .id(selectedEquipment)

                Text(equipmentOptions[selectedEquipment] ?? "")
                    .font(.body)
                    .padding()
                    .background(Color.blue.opacity(0.05))
                    .cornerRadius(12)
            }
            .padding()
        }
    }
}

#Preview {
    Equipment3DView()
}
