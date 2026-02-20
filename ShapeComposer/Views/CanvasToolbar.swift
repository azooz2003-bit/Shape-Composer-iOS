//
//  CanvasToolbar.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/16/26.
//

import SwiftUI

struct CanvasToolbarItem: View {
    let systemIcon: String
    let label: String
    let tintColor: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack {
                Image(systemName: systemIcon)
                Text(label)
            }
            .padding(.vertical)
        }
        .tint(tintColor)
    }
}
