//
//  Transform.swift
//  Cards2
//
//  Created by Gwyn Vaz on 9/17/25.
//

import SwiftUI

struct Transform{
    var size = CGSize(
        width: Settings.defaultElementSize.width,
        height: Settings.defaultElementSize.height)
    var rotation: Angle = .zero
    var offset: CGSize = .zero
}

