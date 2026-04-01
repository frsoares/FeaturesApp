//
//  DangerPage.swift
//  FeaturesApp
//
//  Created by Francisco Miranda Soares on 01/04/26.
//

import SwiftUI

struct DangerPage: View {
    var body: some View {
        VStack {
            Text("🧙‍♂️")
                .font(.largeTitle)
            Text("It's dangerous to go alone. Take this!")
                .font(.title2)
            Text("🗡️")
                .font(.largeTitle)
            NavigationLink {
                TriforcePage()
            } label: {
                Text("Go forward!")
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
    DangerPage()
}
