//
//  WelcomePage.swift
//  FeaturesApp
//
//  Created by Francisco Miranda Soares on 31/03/26.
//

import SwiftUI

struct WelcomePage: View {

    @State private var isNextPresented = false

    var body: some View {
        VStack {
            Text("Welcome to the Features App!")
                .font(.largeTitle)
                .multilineTextAlignment(.center)
                .padding()

            Button("Next") {
                isNextPresented.toggle()
            }
            .buttonStyle(.bordered)
            .buttonBorderShape(.roundedRectangle(radius: 8))
        }
        .fullScreenCover(
            isPresented: $isNextPresented
        ) {
            FeaturesPage()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.yellow)
    }
}

#Preview {
    WelcomePage()
}
