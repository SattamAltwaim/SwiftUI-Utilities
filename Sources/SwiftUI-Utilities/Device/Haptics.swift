//
//  Haptics.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 13/06/2024.
//

import Foundation
import SwiftUI

// MARK: - Haptic Feedback Utility Class
/// A utility class for triggering haptic feedback on supported devices.
///
/// This class provides methods to generate haptic feedback using the built-in
/// `UINotificationFeedbackGenerator` and `UIImpactFeedbackGenerator`. It uses
/// a singleton pattern to ensure consistent access throughout the app.
public class Haptic {
    /// Singleton instance of the `Haptic` class.
    @MainActor
    public static let instance = Haptic()
    
    /// Triggers a notification-style haptic feedback.
    ///
    /// - Parameter type: The type of notification feedback to generate.
    ///   Can be `.success`, `.warning`, or `.error`.
    /// - Example:
    ///   ```swift
    ///   Haptic.instance.notification(type: .success)
    ///   ```
    @MainActor
    public func notification(type: UINotificationFeedbackGenerator.FeedbackType) {
        // Create a notification feedback generator.
        let generator = UINotificationFeedbackGenerator()
        // Trigger the feedback based on the provided type.
        generator.notificationOccurred(type)
    }
    
    /// Triggers an impact-style haptic feedback.
    ///
    /// - Parameter style: The style of impact feedback to generate.
    ///   Can be `.light`, `.medium`, `.heavy`, `.soft`, or `.rigid`.
    /// - Example:
    ///   ```swift
    ///   Haptic.instance.impact(style: .light)
    ///   ```
    @MainActor
    public func impact(style: UIImpactFeedbackGenerator.FeedbackStyle) {
        // Create an impact feedback generator with the specified style.
        let generator = UIImpactFeedbackGenerator(style: style)
        // Trigger the feedback.
        generator.impactOccurred()
    }
}
