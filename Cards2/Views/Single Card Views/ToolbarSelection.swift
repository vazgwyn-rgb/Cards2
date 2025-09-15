//
//  ToolbarSelection.swift
//  Cards2
//
//  Created by Gwyn Vaz on 9/16/25.
//


import Foundation

enum ToolbarSelection: CaseIterable, Identifiable {
    case photoModal, frameModal, stickerModal, textModal
    
    var id: String {
        String(describing: self)
    }
}

