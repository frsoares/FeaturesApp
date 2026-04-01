//
//  TriforcePage.swift
//  FeaturesApp
//
//  Created by Francisco Miranda Soares on 01/04/26.
//

import SwiftUI

struct TriforcePage: View {
    var body: some View {
        VStack (alignment: .center) {
            VStack (spacing: 3) {
                Text("⏶")
                Text("⏶⏶")
                    .offset(CGSize(width: 0, height: -24))
            }
            .font(.largeTitle)
            .foregroundStyle(Color.yellow)
            NavigationLink {
                VictoryPage()
            } label: {
                Text("I have the power! I must save Hyrule!")
                    .padding()
                    .foregroundStyle(Color.white)
                    .background(Color.blue)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
        }
        .toolbarVisibility(.hidden, for: .navigationBar)
    }
}

#Preview {
    TriforcePage()
}
