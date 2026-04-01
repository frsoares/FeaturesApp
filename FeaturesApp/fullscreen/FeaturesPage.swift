//
//  FeaturesPage.swift
//  FeaturesApp
//
//  Created by Francisco Miranda Soares on 31/03/26.
//

import SwiftUI

struct FeaturesPage: View {

    @State private var showNextTwo = false

    @State private var isLiked = false

    var likeColor: Color {
        if isLiked {
            return Color.green
        } else {
            return Color.gray
        }
    }
    var body: some View {
        VStack {
            Image("folha")
                .resizable()
                .frame(width: 100, height: 100)
            Text("""
                 Here are the features:
                 We show stuff in full screen
                 click the buttons below to like
                 """)
                .font(.largeTitle)
                .padding()
                .multilineTextAlignment(.center)

            Button {
                isLiked.toggle()
            } label: {
                Image(systemName: "hand.thumbsup.fill")
                    .foregroundStyle(likeColor)
            }
            .font(.largeTitle)

            Spacer()

            if isLiked {
                VStack {
                    Image(systemName: "face.smiling.fill")
                        .foregroundStyle(.yellow)
                        .font(.system(size: 100))
                    Text("Obrigado por curtir!")
                }
            } else {
                VStack {
                    Image(systemName: "face.smiling.fill")
                        .foregroundStyle(.gray)
                        .rotationEffect(.degrees(180))
                        .font(.system(size: 100))
                    Text("Poxa, não curtiu. Beleza!")
                }
            }

            Spacer()

            Button("Next") {
                withAnimation {
                    showNextTwo.toggle()
                }
            }
            .padding()
            .buttonStyle(.bordered)
            .buttonBorderShape(.roundedRectangle(radius: 8))
        }
        .fullScreenCover(
            isPresented: $showNextTwo
        ) {
            Text("Next two")
        }
    }
}

#Preview {
    FeaturesPage()
}
