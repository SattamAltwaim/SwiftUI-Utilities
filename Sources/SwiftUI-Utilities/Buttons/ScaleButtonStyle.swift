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
@available(iOS 17.0, *)
public struct ScaleButtonStyle: ButtonStyle {
    /// The scale factor applied to the button when pressed.
    public var scale: CGFloat

    /// The haptic feedback style to use when the button is pressed.
    public var hapticImpactStyle: UIImpactFeedbackGenerator.FeedbackStyle

    /// Tracks whether the button is currently pressed.
    @State private var isPressed: Bool

    /// Initializes a new `ScaleButtonStyle` with optional scale and haptic feedback.
    ///
    /// - Parameters:
    ///   - scale: The scaling factor applied when the button is pressed. Default is `0.75`.
    ///   - hapticImpact: The haptic feedback style triggered on press. Default is `.soft`.
    public init(scale: CGFloat = 0.75, hapticImpact: UIImpactFeedbackGenerator.FeedbackStyle = .soft) {
        self.scale = scale
        self.hapticImpactStyle = hapticImpact
        self.isPressed = false
    }
    
    /// Creates the visual representation of the button with scaling and haptic feedback.
    ///
    /// - Parameter configuration: Contains information about the button's state (e.g., `isPressed`).
    /// - Returns: A `View` styled with animations and feedback.
    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(isPressed ? scale : 1) // Apply scaling effect based on press state.
            .onChange(of: configuration.isPressed) { _, newValue in
                withAnimation(.spring) { // Smooth spring animation for scaling.
                    self.isPressed = newValue
                }
                // Trigger haptic feedback when the button is pressed.
                if newValue {
                    Haptic.instance.impact(style: hapticImpactStyle)
                }
            }
    }
}
