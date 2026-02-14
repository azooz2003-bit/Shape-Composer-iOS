//
//  Star.swift
//  ShapeComposer
//
//  Created by Abdulaziz Albahar on 2/13/26.
//

import SwiftUI

struct Star: Shape {
    var points = 5
    var smoothness: Double = 0.45

    nonisolated func path(in rect: CGRect) -> Path {
        let outerRadius = min(rect.width, rect.height) / 2
        let innerRadius = outerRadius * smoothness
        let angleSpacing = (2.0 * Double.pi) / Double(points*2)

        var currAngle = -Double.pi / 2 // to start at the top of the Unit Circle. e.g. -pi/2 => (0, -1)  allows the star path to start at top of SwiftUI coordinates
        var path = Path()
        for i in 0..<(points*2) {
            let radius = i.isMultiple(of: 2) ? outerRadius : innerRadius

            let directionX = cos(currAngle)
            let directionY = sin(currAngle)

            let pointX = rect.midX + directionX * radius
            let pointY = rect.midY + directionY * radius
            let point = CGPoint(x: pointX, y: pointY)
            if i == 0 {
                path.move(to: point)
            } else {
                path.addLine(to: point)
            }

            currAngle += angleSpacing
        }

        path.closeSubpath()

        return path
    }
}

#Preview {
    Star()
        .aspectRatio(1.0, contentMode: .fit)
        .frame(width: 40)
}
