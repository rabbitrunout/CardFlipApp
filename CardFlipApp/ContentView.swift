//
//  ContentView.swift
//  CardFlipApp
//
//  Created by Irina Saf on 2025-09-30.
//
import SwiftUI

struct ContentView: View {
    // массив карточек
    let cards = [
        ("🐶 Dog", "❤️ Loyal friend"),
        ("🐱 Cat", "😺 Independent"),
        ("🐵 Monkey", "🍌 Loves bananas"),
        ("🐧 Penguin", "❄️ Cold weather"),
        ("🐯 Tiger", "🔥 Strong and fast"),
        ("🐸 Frog", "🌿 Likes water"),
        ("🐼 Panda", "🎋 Eats bamboo"),
        ("🦊 Fox", "🦴 Clever and quick")
    ]
    
    // сетка: 2 колонки
    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns, spacing: 16) {
                ForEach(cards, id: \.0) { front, back in
                    CardView(frontText: front, backText: back)
                        .frame(maxWidth: .infinity) // 👈 растягиваем по колонке
                }
            }
            .padding(16)
        }
        .navigationTitle("Card Grid")
    }
}

#Preview {
    ContentView()
}
