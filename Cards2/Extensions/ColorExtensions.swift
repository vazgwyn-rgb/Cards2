//
//  ColorExtensions.swift
//  Cards2
//
//  Created by Gwyn Vaz on 9/17/25.
//

import SwiftUI

extension Color {
    static let colors: [Color] = [
        .green, .red, .blue, .gray, .yellow, .pink, .orange, .purple
    ]
    
    static func random() -> Color {
        colors.randomElement() ?? .black
    }
}


