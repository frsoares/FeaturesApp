//
//  ContentView.swift
//  FeaturesApp
//
//  Created by Francisco Miranda Soares on 31/03/26.
//

import SwiftUI

struct ContentView: View {

    enum Route: Identifiable {
        var id: Self {
            return self
        }

        case fullscreen
        case tabs
        case navstack
    }

    @State private var whereToGo: Route?

    var body: some View {
        // Fullscreen
//        WelcomePage()
        // Tabs
//        TabView {
//            FirstPage()
//            SecondPage()
//            ThirdPage()
//        }
//        .tabViewStyle(.page)
//        .ignoresSafeArea()
//        .font(.title.bold())
        // Navigation Stack
//        NavigationStack {
//            StartPage()
//                .toolbarVisibility(.hidden, for: .navigationBar)
//        }

        VStack {
            Text("Pra onde ir?")
                .font(.largeTitle)
            HStack {
                Button("Fullscreen") {
                    whereToGo = .fullscreen
                }
                Button("Tabs") {
                    whereToGo = .tabs
                }
                Button("Navigation") {
                    whereToGo = .navstack
                }
            }
        }
        .buttonStyle(.glass)
        .buttonBorderShape(.roundedRectangle)
        .fullScreenCover(item: $whereToGo) { route in
            switch route {
            case .fullscreen: WelcomePage()
            case .tabs:
                TabView {
                    FirstPage()
                    SecondPage()
                    ThirdPage()
                }
                .tabViewStyle(.page)
                .ignoresSafeArea()
                .font(.title.bold())
            case .navstack:
                NavigationStack {
                    StartPage()
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
