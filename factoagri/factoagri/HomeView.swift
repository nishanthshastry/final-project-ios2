//
//  HomeView.swift
//  factoagri
//
//  Created by Nishanth S Shastry on 20/05/25.
//

import SwiftUI

struct HomeView: View {
    let agriMint = Color(red: 233/255, green: 248/255, blue: 236/255)

    var body: some View {
        ZStack {
            agriMint.ignoresSafeArea()

            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 18) {
                    
                    Text("Welcome to ")
                        .font(.title2) +
                    Text("FactoAgri!")
                        .font(.title2)
                        .fontWeight(.bold)

                    VStack(spacing: 8) {
                        Image("peasant")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                        Text("Agriculture ")
                            .fontWeight(.bold)
                        + Text("Made Simple!")
                    }

                    HStack(alignment: .center, spacing: 16) {
                        Image("tea")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)

                        VStack(alignment: .leading) {
                            Text("Grow Your ")
                                .fontWeight(.regular)
                            + Text("Knowledge!").fontWeight(.bold)

                            Text("Grow Your ")
                                .fontWeight(.regular)
                            + Text("Future!").fontWeight(.bold)
                        }
                    }

                    HStack(alignment: .center, spacing: 16) {
                        VStack(alignment: .leading) {
                            Text("Farming ")
                                .fontWeight(.bold)
                            + Text("wisdom,")
                            Text("One ")
                                + Text("fact ").fontWeight(.bold)
                                + Text("at a time!")
                        }

                        Image("fertilizer")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                    }

                    VStack(spacing: 12) {
                        Image("planting")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                        VStack(alignment: .leading) {
                            Text("Cultivate Your ")
                            + Text("Understanding").fontWeight(.bold)
                            + Text(" of Farming")
                        }
                    }
                    .multilineTextAlignment(.center)

                    HStack(spacing: 16) {
                        Image("roots")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                        VStack(alignment: .leading) {
                            Text("Uncover the ")
                            + Text("Roots").fontWeight(.bold)
                            + Text(" of")
                            Text("Agriculture!")
                                .fontWeight(.bold)
                        }
                    }

                    Spacer(minLength: 20) // optional padding at bottom
                }
                .padding()
            }
        }
    }
}

#Preview {
    HomeView()
}
