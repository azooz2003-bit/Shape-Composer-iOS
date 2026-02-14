//
//  DraggableCircleView.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/13/26.
//


import SwiftUI

struct DraggableCircleView: View {
    // 1. Store the current drag translation in a @State property
    @State private var dragAmount = CGSize.zero

    var body: some View {
        Circle()
            .fill(Color.blue)
            .frame(width: 100, height: 100)
            // 2. Apply the offset based on the drag amount
            .offset(dragAmount)
            // 3. Attach the DragGesture to the view
            .gesture(
                DragGesture()
                    .onChanged { value in
                        // Update the drag amount as the gesture progresses
                        dragAmount = value.translation
                    }
                    .onEnded { value in
                        // Optionally, you can animate the view to a final position
                        // or reset the position when the drag ends
                        withAnimation(.spring()) {
                            // Example: Snap back to original position
                            // dragAmount = .zero

                            // Example: Keep the view at the new location
                            // The offset will persist because we only updated 'dragAmount'
                            // in onChanged
                        }
                    }
            )
            .padding(20)
    }
}

#Preview {
    DraggableCircleView()
}
