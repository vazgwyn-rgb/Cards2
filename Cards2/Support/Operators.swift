//
//  Operators.swift
//  Cards2
//
//  Created by Gwyn Vaz on 9/17/25.
//

import SwiftUI

func + (left: CGSize, right: CGSize) -> CGSize {
    CGSize(
        width: left.width + right.width,
        height: left.height + right.height
    )
}
