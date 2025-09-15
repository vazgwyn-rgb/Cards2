//
//  StickerModal.swift
//  Cards2
//
//  Created by Gwyn Vaz on 9/21/25.
//

import SwiftUI

struct StickerModal: View {
    
    @State private var stickerNames: [String] = []
    let columns = [
        GridItem(.adaptive(minimum: 120), spacing: 10)
    ]
    @Binding var stickerImage: UIImage?
    @Environment(\.dismiss) var dismiss
    
    static func loadStickers() -> [String] {
        var themes: [URL] = []
        var stickerNames: [String] = []
        
        
        let fileManager = FileManager.default
        if let resourcePath = Bundle.main.resourcePath,
           let enumerator = fileManager.enumerator(at: URL(fileURLWithPath: resourcePath + "/Stickers"), includingPropertiesForKeys: nil, options: [
            .skipsSubdirectoryDescendants,
            .skipsHiddenFiles
           ]) {
            
            for case let url as URL in enumerator
            where url.hasDirectoryPath {
                themes.append(url)
            }
        }
        for theme in themes {
            if let files = try? fileManager.contentsOfDirectory(atPath: theme.path) {
                for file in files {
                    stickerNames.append(theme.path + "/" +
                                        file)
                }
            }
        }
        return stickerNames
    }
    
    func image(from path: String) -> UIImage {
        print("loading:", (path as NSString).lastPathComponent)
        return UIImage(contentsOfFile: path) ?? UIImage.error
            }
        
    var body: some View {
        ScrollView {
            LazyVGrid(columns: columns) {
                ForEach(stickerNames, id: \.self) { path in
                    Image(uiImage: image(from: path))
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .onTapGesture {
                            stickerImage = image(from: path)
                            dismiss()
                    }
                }
            }
        }
        .onAppear {
            stickerNames = Self.loadStickers()
        
        }
        }
    }


#Preview {
    StickerModal(stickerImage: .constant(UIImage()))
}
