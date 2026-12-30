//
//  ScaleButtonStyle.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 06/01/2025.
//

import SwiftUI

// MARK: - Custom Button Style for Scaling Effect
/// A custom `ButtonStyle` that adds a scaling effect and haptic feedback when the button is pressed.
///
/// This style allows you to apply a scaling animation to any button and optionally trigger
/// haptic feedback for a more tactile user experience.
@available(iOS 17.0, macOS 14.0, *)
public struct ScaleButtonStyle: ButtonStyle {
    /// The scale factor applied to the button when pressed.
    public var scale: CGFloat

    /// The haptic feedback style to use when the button is pressed.
    public var hapticImpactStyle: HapticImpactStyle

    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    public init(scale: CGFloat = 0.75, hapticImpact: HapticImpactStyle = .soft) {
        self.scale = scale
        self.hapticImpactStyle = hapticImpact
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed && !reduceMotion ? scale : 1)
            .animation(reduceMotion ? nil : .spring, value: configuration.isPressed)
            .onChange(of: configuration.isPressed) { _, pressed in
                if pressed { Haptic.instance.impact(style: hapticImpactStyle) }
            }
    }
}
