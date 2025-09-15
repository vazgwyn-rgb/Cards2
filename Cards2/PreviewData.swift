

import SwiftUI

let initialCards: [Card] = [
  Card(backgroundColor: .green, elements: initialElements),
  Card(backgroundColor: .orange, elements: initialElements),
  Card(backgroundColor: .red, elements: initialElements),
  Card(backgroundColor: .purple, elements: initialElements),
  Card(backgroundColor: .yellow, elements: initialElements)
]

let scale: CGFloat = 1.2

let initialElements: [CardElement] = [
  ImageElement(
    transform: Transform(
      size: CGSize(width: 255, height: 185),
      rotation: .init(degrees: 10),
      offset: CGSize(width: 40, height: -220)
    ),
    uiImage: UIImage(named: "hedgehog1")
    ),
  ImageElement(
    transform: Transform(offset: CGSize(width: -62, height: 0)),
    uiImage: UIImage(named: "hedgehog3")),
  ImageElement(
    transform: Transform(
      size: CGSize(width: 295, height: 210),
      rotation: .init(degrees: -15),
      offset: CGSize(width: -5, height: 178)),
    uiImage: UIImage(named: "hedgehog2")),
  TextElement(
    transform: Transform(
        size: CGSize(
            width: Settings.defaultElementSize.width * scale,
            height: Settings.defaultElementSize.height * scale
      ),
      rotation: .zero,
      offset: CGSize(width: -38, height: -120)
  ),
    text: "Hedgehogs!!!",
    textColor: .blue
)
]

