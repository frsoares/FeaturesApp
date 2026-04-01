//
//  StartPage.swift
//  FeaturesApp
//
//  Created by Francisco Miranda Soares on 01/04/26.
//

import SwiftUI

struct StartPage: View {
    var body: some View {
        VStack {
            Text("Start here")
            NavigationLink {
                DangerPage()
            } label: {
                Text("Start")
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
    NavigationStack {
        StartPage()
    }
}
