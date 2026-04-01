//
//  VictoryPage.swift
//  FeaturesApp
//
//  Created by Francisco Miranda Soares on 01/04/26.
//

import SwiftUI

struct VictoryPage: View {
    var body: some View {
        VStack (alignment: .center) {
            Text("✨ You defeated Gannon and saved Hyrule! ✨")
                .font(.title.bold())
                .multilineTextAlignment(.center)
            Text("🧚")
                .font(.system(size: 120))
        }
        .toolbarVisibility(.hidden, for: .navigationBar)
    }
}

#Preview {
    VictoryPage()
}
