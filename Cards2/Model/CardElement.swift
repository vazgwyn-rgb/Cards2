//
//  CardElement.swift
//  Cards2
//
//  Created by Gwyn Vaz on 9/17/25.
//

import SwiftUI

protocol CardElement {
    var id: UUID { get }
    var transform: Transform { get set }
}

extension CardElement {
    func index(in array: [CardElement]) -> Int? {
        array.firstIndex { $0.id == id }
    }
}


struct ImageElement: CardElement {
    let id = UUID()
    var transform = Transform()
    var uiImage: UIImage?
    
    var image: Image {
        Image(uiImage: uiImage ?? UIImage.error)
    }
}

struct TextElement: CardElement {
    let id = UUID()
    var transform = Transform()
    var text = ""
    var textColor = Color.black
    var textFont = "Gill Sans"
}
