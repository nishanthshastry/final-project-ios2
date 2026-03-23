//
//  HarvestCalculatorView.swift
//  factoagri
//
//  Created by Nishanth S Shastry on 20/05/25.
//

import SwiftUI

struct HarvestCalculatorView: View {
    @State private var plantsHarvested = 1200.0
    @State private var avgYieldPerPlant = 0.5
    @State private var salePrice = 2.0
    @State private var productionCost = 800.0

    @State private var totalYield = 0.0
    @State private var revenue = 0.0
    @State private var profit = 0.0

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                VStack(alignment: .leading, spacing: 14) {
                    HStack {
                        Text("Plants Harvested")
                        Spacer()
                        TextField("", value: $plantsHarvested, format: .number)
                            .keyboardType(.decimalPad)
                            .frame(width: 80)
                            .textFieldStyle(.roundedBorder)
                    }

                    HStack {
                        Text("Avg Yield per Plant")
                        Spacer()
                        TextField("", value: $avgYieldPerPlant, format: .number)
                            .keyboardType(.decimalPad)
                            .frame(width: 60)
                            .textFieldStyle(.roundedBorder)
                        Text("kg")
                    }

                    HStack {
                        Text("Sale Price")
                        Spacer()
                        TextField("", value: $salePrice, format: .number)
                            .keyboardType(.decimalPad)
                            .frame(width: 60)
                            .textFieldStyle(.roundedBorder)
                        Text("$/kg")
                    }

                    HStack {
                        Text("Production Cost")
                        Spacer()
                        TextField("", value: $productionCost, format: .number)
                            .keyboardType(.decimalPad)
                            .frame(width: 80)
                            .textFieldStyle(.roundedBorder)
                        Text("USD")
                    }
                }
                .padding()
                .background(Color(red: 1.0, green: 0.96, blue: 0.78)) // light yellow
                .cornerRadius(16)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.orange.opacity(0.6), lineWidth: 1)
                )
                .padding(.horizontal)

                Button(action: {
                    totalYield = plantsHarvested * avgYieldPerPlant
                    revenue = totalYield * salePrice
                    profit = revenue - productionCost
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
                        Text("Total Yield")
                        Spacer()
                        Text("\(totalYield, specifier: "%.0f") kg")
                            .underline()
                    }

                    HStack {
                        Text("Revenue")
                        Spacer()
                        Text("$\(revenue, specifier: "%.0f")")
                            .underline()
                    }

                    HStack {
                        Text("Profit")
                        Spacer()
                        Text("$\(profit, specifier: "%.0f")")
                            .underline()
                    }
                }
                .padding()
                .background(Color(red: 0.85, green: 1.0, blue: 0.85)) // light green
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
    HarvestCalculatorView()
}
