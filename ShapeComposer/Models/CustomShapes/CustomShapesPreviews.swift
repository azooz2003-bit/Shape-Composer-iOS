//
//  CustomShapesPreviews.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/13/26.
//

import SwiftUI

#Preview {
    HStack(spacing: 30) {
        Triangle()
            .fill(.blue)
            .frame(width: 80, height: 80)

        Star()
            .fill(.yellow)
            .frame(width: 80, height: 80)

        Heart()
            .fill(.red)
            .frame(width: 80, height: 80)
    }
    .padding()
}
