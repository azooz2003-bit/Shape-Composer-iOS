//
//  CanvasViewModel.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/13/26.
//

import SwiftUI
import Photos

@Observable
class CanvasViewModel {
    var shapes: [ComposableShape] = []
    var selectedShapeId: UUID?

    func addShape(type: ShapeType) {
        let newShape = ComposableShape(
            type: type,
            position: CGPoint(x: 300, y: 300),
            color: randomColor()
        )
        shapes.append(newShape)
        selectedShapeId = newShape.id
    }

    func randomColor() -> Color {
        Color(red: .random(in: 0...1), green: .random(in: 0...1), blue: .random(in: 0...1))
    }

    func updateShapePosition(id: UUID, position: CGPoint) {
        guard let i = shapes.firstIndex (where: { $0.id == id }) else { return }
        selectShape(id: id)
        shapes[i].position = position
    }

    func updateSelectedShapeColor(_ color: Color) {
        guard let i = shapes.firstIndex(where: { $0.id == selectedShapeId }) else {
            return
        }
        shapes[i].color = color
    }

    func selectShape(id: UUID) {
        guard selectedShapeId != id else { return }
        selectedShapeId = id
    }

    func clearCanvas() {
        shapes.removeAll()
        selectedShapeId = nil
    }

    func color(for shape: ComposableShape) -> Color? {
        shapes.first { $0 == shape }?.color
    }

    // MARK: Photo Saving

    enum SaveError: LocalizedError {
        case imageCreationFailed, photoLibraryAccessNotGranted, imageSavingFailed(Error)
    }

    @ViewBuilder
    private func renderableCanvas() -> some View {
        ZStack {
            Color.white

            ForEach(shapes) { shape in
                ShapeItemView(shape: shape)
                    .position(shape.position)
            }
        }
        .frame(width: 400, height: 500)
        // TODO: use real screen width
    }

    func saveToPhotos() async throws(SaveError) {
        let renderer = ImageRenderer(content: renderableCanvas())
        renderer.scale = 3.0
        guard let image = renderer.uiImage else {
            throw .imageCreationFailed
        }

        let status = await PHPhotoLibrary.requestAuthorization(for: .addOnly)

        guard status == .authorized else {
            throw .photoLibraryAccessNotGranted
        }

        do {
            try await PHPhotoLibrary.shared().performChanges {
                PHAssetChangeRequest.creationRequestForAsset(from: image)
            }
        } catch (let err) {
            throw .imageSavingFailed(err)
        }
    }

}
