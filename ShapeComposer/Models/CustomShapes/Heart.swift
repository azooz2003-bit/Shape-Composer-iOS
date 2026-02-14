//
//  Heart.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/13/26.
//

import SwiftUI

struct Heart: Shape {
    nonisolated func path(in rect: CGRect) -> Path {
        var path = Path()
        let width = rect.width
        let height = rect.height

        path.move(to: CGPoint(x: rect.midX, y: rect.maxY))

        let heartLeadingPoint = CGPoint(x: 0, y: height / 4)
        path.addCurve(
            to: heartLeadingPoint,
            control1: CGPoint(x: width / 2, y: height * 3 / 4),
            control2: CGPoint(x: 0, y: height / 2)
        )

        path.addArc(
            center: CGPoint(x: width / 4, y: height / 4),
            radius: width / 4,
            startAngle: .degrees(180),
            endAngle: .degrees(0),
            clockwise: false
        )

        path.addArc(
            center: CGPoint(x: width * 3 / 4, y: height / 4),
            radius: width / 4,
            startAngle: .degrees(180),
            endAngle: .degrees(0),
            clockwise: false
        )

        let heartBottomEdge = CGPoint(x: width / 2, y: height)
        path.addCurve(
            to: heartBottomEdge,
            control1: CGPoint(x: width, y: height / 2),
            control2: CGPoint(x: width / 2, y: height * 3 / 4)
        )
        return path
    }
}

#Preview {
    Heart()
        .stroke(.red, lineWidth: 2)
        .frame(width: 40, height: 40)
}
