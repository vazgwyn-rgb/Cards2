//
//  SingleCardView.swift
//  Cards2
//
//  Created by Gwyn Vaz on 9/16/25.
//

import SwiftUI

struct SingleCardView: View {
    @Binding var card: Card
    @Environment(\.dismiss) var dismiss
    @State private var currentModal: ToolbarSelection?
    
    var content: some View {
        card.backgroundColor
    }
    
    var body: some View {
        NavigationStack {
            CardDetailView(card: $card)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Done") { dismiss() }
            }
        }
    }
        .modifier(CardToolbar(currentModal: $currentModal, card: $card))
       
    }
}
            
                
        
    


#Preview {
    @Previewable @State var card = initialCards[0]
    SingleCardView(card: $card)
}
