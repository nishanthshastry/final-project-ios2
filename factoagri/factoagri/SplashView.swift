//
//  SplashView.swift
//  factoagri
//
//  Created by Nishanth S Shastry on 20/05/25.
//
import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    @State private var fadeOut = false
    @State private var eastIn = false
    @State private var westIn = false
    @State private var northIn = false
    @State private var southIn = false

    var body: some View {
        if isActive {
            MainTabView()
        } else {
            GeometryReader { geo in
                ZStack {
                    Color.white
                        .ignoresSafeArea()

                    VStack {
                        Spacer()

                        // Top (north) globe
                        Image("eurasia")
                            .resizable()
                            .scaledToFit()
                            .frame(width: geo.size.width * 0.15)
                            .offset(y: northIn ? 0 : -geo.size.height * 0.2)
                            .opacity(fadeOut ? 0 : 1)

                        HStack {
                            // Left (west)
                            Image("eastasiaoceania")
                                .resizable()
                                .scaledToFit()
                                .frame(width: geo.size.width * 0.15)
                                .offset(x: westIn ? 0 : -geo.size.width * 0.4)
                                .opacity(fadeOut ? 0 : 1)

                            Spacer()

                            // Title
                            Text("FactoAgri")
                                .font(.system(size: geo.size.width * 0.08, weight: .bold))
                                .foregroundColor(.black)
                                .opacity(fadeOut ? 0 : 1)

                            Spacer()

                            // Right (east)
                            Image("americas")
                                .resizable()
                                .scaledToFit()
                                .frame(width: geo.size.width * 0.15)
                                .offset(x: eastIn ? 0 : geo.size.width * 0.4)
                                .opacity(fadeOut ? 0 : 1)
                        }
                        .padding(.horizontal, geo.size.width * 0.1)

                        // Bottom (south) globe
                        Image("mideastafrica")
                            .resizable()
                            .scaledToFit()
                            .frame(width: geo.size.width * 0.15)
                            .offset(y: southIn ? 0 : geo.size.height * 0.2)
                            .opacity(fadeOut ? 0 : 1)

                        Spacer()

                        // Roots image
                        Image("roots")
                            .resizable()
                            .scaledToFit()
                            .frame(width: geo.size.width * 0.18)
                            .opacity(fadeOut ? 0 : 1)
                            .padding(.bottom, geo.safeAreaInsets.bottom + 20)
                    }
                    .padding()
                    .animation(.easeInOut(duration: 1.5), value: fadeOut)
                    .animation(.easeInOut(duration: 1.5), value: northIn)
                    .animation(.easeInOut(duration: 1.5), value: southIn)
                    .animation(.easeInOut(duration: 1.5), value: eastIn)
                    .animation(.easeInOut(duration: 1.5), value: westIn)
                }
                .onAppear {
                    withAnimation {
                        northIn = true
                        southIn = true
                        eastIn = true
                        westIn = true
                    }

                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        withAnimation {
                            northIn = false
                            southIn = false
                            eastIn = false
                            westIn = false
                            fadeOut = true
                        }

                        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                            isActive = true
                        }
                    }
                }
            }
        }
    }
}
