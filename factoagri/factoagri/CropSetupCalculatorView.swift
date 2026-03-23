//
//  CropSetupCalculatorView.swift
//  factoagri
//
//  Created by Nishanth S Shastry on 20/05/25.
//

import SwiftUI

struct CropSetupCalculatorView: View {
    @State private var cropType = "Wheat"
    @State private var areaSize = 5.0
    @State private var seedSpacingX = 20.0
    @State private var seedSpacingY = 10.0
    @State private var fertilizerRate = 50.0
    @State private var waterRequirement = 600.0

    @State private var seedsNeeded = 0.0
    @State private var fertilizerNeeded = 0.0
    @State private var waterNeeded = 0.0

    let cropDefaults: [String: (spacingX: Double, spacingY: Double, fertilizer: Double, water: Double)] = [
        "Wheat": (20, 10, 50, 600),
        "Corn":  (30, 20, 60, 800),
        "Rice":  (15, 15, 70, 900),
        "Barley": (18, 10, 40, 500),
        "Soybean": (25, 15, 55, 700)
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        Text("Crop Type")
                        Spacer()
                        Picker("Crop Type", selection: $cropType) {
                            ForEach(cropDefaults.keys.sorted(), id: \.self) {
                                Text($0).tag($0)
                            }
                        }
                        .onChange(of: cropType) { newCrop in
                            if let defaults = cropDefaults[newCrop] {
                                seedSpacingX = defaults.spacingX
                                seedSpacingY = defaults.spacingY
                                fertilizerRate = defaults.fertilizer
                                waterRequirement = defaults.water
                            }
                        }
                        .labelsHidden()
                        .pickerStyle(MenuPickerStyle())
                    }

                    HStack {
                        Text("Area Size:")
                        Spacer()
                        TextField("", value: $areaSize, format: .number)
                            .keyboardType(.decimalPad)
                            .frame(width: 60)
                            .textFieldStyle(.roundedBorder)
                        Text("Hectare")
                    }

                    HStack {
                        Text("Seed Spacing:")
                        Spacer()
                        TextField("", value: $seedSpacingX, format: .number)
                            .keyboardType(.decimalPad)
                            .frame(width: 40)
                            .textFieldStyle(.roundedBorder)
                        Text("cm x")
                        TextField("", value: $seedSpacingY, format: .number)
                            .keyboardType(.decimalPad)
                            .frame(width: 40)
                            .textFieldStyle(.roundedBorder)
                        Text("cm")
                    }

                    HStack {
                        Text("Fertiliser Rate:")
                        Spacer()
                        TextField("", value: $fertilizerRate, format: .number)
                            .keyboardType(.decimalPad)
                            .frame(width: 60)
                            .textFieldStyle(.roundedBorder)
                        Text("kg/hectare")
                    }

                    HStack {
                        Text("Water Requirement:")
                        Spacer()
                        TextField("", value: $waterRequirement, format: .number)
                            .keyboardType(.decimalPad)
                            .frame(width: 60)
                            .textFieldStyle(.roundedBorder)
                        Text("liters/hectare")
                    }
                }
                .padding()
                .background(Color(red: 1.0, green: 0.96, blue: 0.78)) // soft yellow
                .cornerRadius(16)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.orange.opacity(0.6), lineWidth: 1)
                )
                .padding(.horizontal)

                Button(action: {
                    let plantsPerHectare = (10000 * 100) / (seedSpacingX * seedSpacingY)
                    seedsNeeded = plantsPerHectare * areaSize / 1000 // kg
                    fertilizerNeeded = fertilizerRate * areaSize
                    waterNeeded = waterRequirement * areaSize
                }) {
                    Text("Calculate")
                        .fontWeight(.bold)
                        .padding(.horizontal, 24)
                        .padding(.vertical, 8)
                        .background(Color.white)
                        .cornerRadius(8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.blue, lineWidth: 1)
                        )
                }

                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        Text("Seeds needed")
                        Spacer()
                        Text("\(seedsNeeded, specifier: "%.0f") kg")
                            .underline()
                    }

                    HStack {
                        Text("Fertiliser needed")
                        Spacer()
                        Text("\(fertilizerNeeded, specifier: "%.0f") kg")
                            .underline()
                    }

                    HStack {
                        Text("Water needed")
                        Spacer()
                        Text("\(waterNeeded, specifier: "%.0f") liters")
                            .underline()
                    }
                }
                .padding()
                .background(Color(red: 0.85, green: 1.0, blue: 0.85)) // soft green
                .cornerRadius(16)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.green.opacity(0.6), lineWidth: 1)
                )
                .padding(.horizontal)
            }
            .padding(.vertical)
        }
    }
}

#Preview {
    CropSetupCalculatorView()
}
