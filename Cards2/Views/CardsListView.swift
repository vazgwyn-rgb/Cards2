//
//  CardsListView.swift
//  Cards2
//
//  Created by Gwyn Vaz on 9/16/25.
//

import SwiftUI

struct CardsListView: View {
    @State private var selectedCard: Card?
    @EnvironmentObject var store: CardStore
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack {
                ForEach(store.cards) { card in
                    CardThumbnail(card: card)
                        .onTapGesture {
                            selectedCard = card
                        }
                }
            }
        }
          
        .fullScreenCover(item: $selectedCard) { card in
            if let index = store.index(for: card) {
                SingleCardView(card: $store.cards[index])
            } else {
                fatalError("Unable to locate selected card")
            }
        }
    }
}

#Preview {
    CardsListView()
        .environmentObject(CardStore(defaultData: true))
}



