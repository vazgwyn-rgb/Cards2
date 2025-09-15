//
//  BottomToolbar.swift
//  Cards2
//
//  Created by Gwyn Vaz on 9/17/25.
//

import SwiftUI

struct ToolbarButton: View {
    
    let modal: ToolbarSelection

    var body: some View {
        let data = Self.modalButton[modal] ?? ("Unknown", "questionmark.circle")
        
        VStack {
            Image(systemName: data.imageName)
                .font(.largeTitle)
            Text(data.text)
        }
        .padding(.top)
    }
    
    private static let modalButton: [ToolbarSelection: (text: String, imageName: String)] = [
        .photoModal: ("Photos", "photo"),
        .frameModal: ("Frames", "square.on.circle"),
        .stickerModal: ("Stickers", "heart.circle"),
        .textModal: ("Text", "textformat")
        ]
    }


struct BottomToolbar: View {
    
    @Binding var modal: ToolbarSelection?
    
    var body: some View {
        HStack {
            ForEach(ToolbarSelection.allCases) { selection in
                Button {
                    modal = selection
                } label: {
                    ToolbarButton(modal: selection)
                }
            }
        }
    }
}

#Preview {
    BottomToolbar(modal: .constant(.stickerModal))
}
