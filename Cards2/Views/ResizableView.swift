//
//  ResizableView.swift
//  Cards2
//
//  Created by Gwyn Vaz on 9/17/25.
//

import SwiftUI

struct ResizableView: ViewModifier {
    
    
    @Binding var transform: Transform
    @State private var previousOffset: CGSize = .zero
    @State private var previousRotation: Angle = .zero
    @State private var liveScale: CGFloat = 1.0
    
    var dragGesture: some Gesture {
        DragGesture()
            .onChanged { value in
                transform.offset = value.translation + previousOffset
            }
            .onEnded { _ in
                previousOffset = transform.offset
            }
                
                
    }
    
    var rotationGesture: some Gesture {
        RotationGesture()
            .onChanged { rotation in
                transform.rotation += rotation - previousRotation
                previousRotation = rotation
            }
            .onEnded { _ in
                previousRotation = .zero
            }
    }
    
    var scaleGesture: some Gesture {
        MagnificationGesture()
            .onChanged { scale in
                liveScale = scale
            }
            .onEnded { scale in
                
                transform.size.width *= scale
                transform.size.height *= scale
                liveScale = 1.0
            }
    }

    func body(content: Content) -> some View {
        content
            .frame(width: transform.size.width, height: transform.size.height)
            .rotationEffect(transform.rotation)
            .scaleEffect(liveScale)
            .offset(transform.offset)
            .contentShape(Rectangle())
            .highPriorityGesture(dragGesture)
            .simultaneousGesture(rotationGesture)
            .simultaneousGesture(scaleGesture)
            .onAppear {
                previousOffset = transform.offset
            }
    }
}

extension View {
    func resizableView(transform: Binding<Transform>) -> some View {
        modifier(ResizableView(transform: transform))
    }
}

#Preview {
    @Previewable @State var transform = Transform()
    RoundedRectangle(cornerRadius: 30)
        .foregroundStyle(.blue)
        .resizableView(transform: $transform)
}
