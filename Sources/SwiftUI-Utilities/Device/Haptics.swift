//
//  Haptics.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 13/06/2024.
//

#if canImport(UIKit)
import UIKit
#elseif os(macOS)
import AppKit
#endif
import Foundation
import SwiftUI

// MARK: - Cross-platform Haptic Feedback Types

/// Cross-platform haptic feedback types for notification feedback
public enum HapticNotificationType: Sendable {
    case success
    case warning
    case error
    
    #if canImport(UIKit)
    var uiKitType: UINotificationFeedbackGenerator.FeedbackType {
        switch self {
        case .success: return .success
        case .warning: return .warning
        case .error: return .error
        }
    }
    #endif
}

/// Cross-platform haptic feedback types for impact feedback
public enum HapticImpactStyle: Sendable {
    case light
    case medium
    case heavy
    case soft
    case rigid
    
    #if canImport(UIKit)
    var uiKitStyle: UIImpactFeedbackGenerator.FeedbackStyle {
        switch self {
        case .light: return .light
        case .medium: return .medium
        case .heavy: return .heavy
        case .soft: return .soft
        case .rigid: return .rigid
        }
    }
    #endif
}

// MARK: - Haptic Feedback Utility Class
/// A utility class for triggering haptic feedback on supported devices.
///
/// This class provides methods to generate haptic feedback using platform-specific
/// haptic generators. On iOS, it uses UIKit's feedback generators. On macOS,
/// supported trackpads use the generic AppKit feedback pattern.
/// It uses a singleton pattern to ensure consistent access throughout the app.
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
    public func notification(type: HapticNotificationType) {
        #if canImport(UIKit)
        // Create a notification feedback generator.
        let generator = UINotificationFeedbackGenerator()
        // Trigger the feedback based on the provided type.
        generator.notificationOccurred(type.uiKitType)
        #elseif os(macOS)
        NSHapticFeedbackManager.defaultPerformer.perform(.generic, performanceTime: .now)
        #endif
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
    public func impact(style: HapticImpactStyle) {
        #if canImport(UIKit)
        // Create an impact feedback generator with the specified style.
        let generator = UIImpactFeedbackGenerator(style: style.uiKitStyle)
        // Trigger the feedback.
        generator.impactOccurred()
        #elseif os(macOS)
        NSHapticFeedbackManager.defaultPerformer.perform(.generic, performanceTime: .now)
        #endif
    }
}
