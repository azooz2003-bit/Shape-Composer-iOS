//
//  ContentView.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/12/26.
//

import SwiftUI

struct ContentView: View {
    @State var canvasVM = CanvasViewModel()
    var body: some View {
        CanvasView(canvasVM: canvasVM)
            .toolbar {
                ToolbarItem(placement: .bottomBar) {
                    Button(role: .confirm, action: {
                        canvasVM.addShape(type: .rectangle)
                    })
                }
            }
    }
}

#Preview {
    ContentView()
}
