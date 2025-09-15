//
//  CardThumbnail.swift
//  Cards2
//
//  Created by Gwyn Vaz on 9/16/25.
//

import SwiftUI

struct CardThumbnail: View {
    let card: Card
    var body: some View {
        RoundedRectangle(cornerRadius: 15)
            .foregroundStyle(card.backgroundColor)
            .frame(
                width: Settings.thumbnailSize.width,
                height: Settings.thumbnailSize.height)
    }
    
}

#Preview {
    CardThumbnail(card: initialCards[0])
}
