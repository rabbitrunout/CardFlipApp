//
//  CardView.swift
//  CardFlipApp
//
//  Created by Irina Saf on 2025-09-30.
//

import SwiftUI

struct CardView: View {
    let frontText: String
    let backText: String
    
    @State private var flipped = false
    
    var body: some View {
        ZStack {
            // Front
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.blue.gradient)
                .overlay(
                    Text(frontText)
                        .font(.largeTitle)
                        .foregroundColor(.white)
                        .padding()
                )
                .opacity(flipped ? 0.0 : 1.0)
            
            // Back
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.orange.gradient)
                .overlay(
                    Text(backText)
                        .font(.title2)
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .padding()
                        .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0)) // фикс зеркала
                )
                .opacity(flipped ? 1.0 : 0.0)
        }
        .aspectRatio(2/3, contentMode: .fit) // 👈 гармоничные пропорции (как игральные карты)
        .shadow(radius: 5)
        .rotation3DEffect(
            .degrees(flipped ? 180 : 0),
            axis: (x: 0, y: 1, z: 0)
        )
        .animation(.spring(response: 0.5, dampingFraction: 0.7), value: flipped)
        .onTapGesture {
            flipped.toggle()
        }
    }
}

#Preview {
    CardView(frontText: "Front", backText: "Back")
        .frame(width: 150) // можно задать ширину для превью
}

