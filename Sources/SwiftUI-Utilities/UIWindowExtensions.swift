//
//  UIWindowExtensions.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 23/06/2024.
//

#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif
import SwiftUI

// MARK: - UIApplication Key Window Extension

#if canImport(UIKit)
@available(iOS 15.0, *)
public extension UIApplication {
    /// Retrieves the currently active key window in the application.
    ///
    /// This property scans all connected scenes in the application and finds the one
    /// that is currently active and has a key window. This is particularly useful
    /// in multi-scene setups or when dealing with applications supporting multiple windows.
    ///
    /// ### How It Works:
    /// - It filters connected scenes to find those in the `.foregroundActive` state.
    /// - From these, it attempts to locate a `UIWindowScene` that has a `keyWindow`.
    ///
    /// - Returns: The currently active `UIWindow` if one exists, otherwise `nil`.
    static var keyWindow: UIWindow? {
        UIApplication.shared
            .connectedScenes.lazy
            .compactMap { $0.activationState == .foregroundActive ? ($0 as? UIWindowScene) : nil }
            .first(where: { $0.keyWindow != nil })?
            .keyWindow
    }
}
#endif

// MARK: - Environment Key for Safe Area Insets

#if canImport(UIKit)
@available(iOS 15.0, *)
private struct SafeAreaInsetsKey: EnvironmentKey {
    /// The default value for safe area insets.
    ///
    /// This value is returned when a proper value cannot be resolved (e.g., when
    /// running in an environment without a visible window or when the insets are unavailable).
    ///
    /// - Note: This property must not access any main-thread-bound code as it satisfies
    ///         a protocol requirement that does not guarantee main-thread execution.
    static var defaultValue: EdgeInsets {
        EdgeInsets()
    }

    /// Resolves the safe area insets of the current key window.
    ///
    /// This function retrieves the insets from the key window if it exists. It is marked
    /// with `@MainActor` to ensure that it is always called on the main thread, as accessing
    /// the `UIApplication` and window hierarchy requires main-thread context.
    ///
    /// - Returns: The resolved `EdgeInsets` or a default `EdgeInsets()` if no key window is found.
    @MainActor
    static func resolveValue() -> EdgeInsets {
        UIApplication.keyWindow?.safeAreaInsets.swiftUiInsets ?? EdgeInsets()
    }
}
#endif

// MARK: - Environment Values Extension

#if canImport(UIKit)
@available(iOS 15.0, *)
public extension EnvironmentValues {
    /// Provides the safe area insets of the current key window as an environment value.
    ///
    /// This property uses the `SafeAreaInsetsKey` to fetch the appropriate insets. It attempts
    /// to resolve the insets asynchronously using the main-thread-bound `resolveValue` method.
    /// If resolution has not completed yet, it will return the fallback `defaultValue`.
    ///
    /// ### Example Usage:
    /// ```swift
    /// struct ContentView: View {
    ///     @Environment(\.safeAreaInsets) var safeAreaInsets
    ///
    ///     var body: some View {
    ///         Text("Top Safe Area: \(safeAreaInsets.top)")
    ///     }
    /// }
    /// ```
    var safeAreaInsets: EdgeInsets {
        get {
            Task {
                // Asynchronously resolve the safe area insets on the main thread.
                await SafeAreaInsetsKey.resolveValue()
            }
            return SafeAreaInsetsKey.defaultValue // Fallback value until resolution completes.
        }
    }
}
#endif

// MARK: - UIEdgeInsets to SwiftUI EdgeInsets Conversion

#if canImport(UIKit)
@available(iOS 13.0, *)
private extension UIEdgeInsets {
    /// Converts UIKit's `UIEdgeInsets` to SwiftUI's `EdgeInsets`.
    ///
    /// This is useful when working with UIKit components that need to interface
    /// with SwiftUI layouts, allowing consistent use of edge insets across both frameworks.
    ///
    /// - Returns: A `SwiftUI.EdgeInsets` equivalent of the `UIEdgeInsets`.
    var swiftUiInsets: EdgeInsets {
        EdgeInsets(top: top, leading: left, bottom: bottom, trailing: right)
    }
}
#endif

// MARK: - UIWindow Extensions

#if canImport(UIKit)
@available(iOS 13.0, *)
public extension UIWindow {
    /// Retrieves the current key window in the application.
    ///
    /// This property iterates over all connected scenes in the application, specifically looking
    /// for `UIWindowScene` instances. It then checks the windows within each scene to find one
    /// marked as the `keyWindow`. This property ensures compatibility with multi-scene setups.
    ///
    /// - Returns: The current key `UIWindow`, or `nil` if no such window exists.
    static var current: UIWindow? {
        for scene in UIApplication.shared.connectedScenes {
            guard let windowScene = scene as? UIWindowScene else { continue }
            for window in windowScene.windows {
                if window.isKeyWindow { return window }
            }
        }
        return nil
    }
}
#endif

// MARK: - UIScreen Extensions

#if canImport(UIKit)
@available(iOS 13.0, *)
public extension UIScreen {
    /// Retrieves the current screen associated with the key window.
    ///
    /// This property fetches the `UIScreen` instance that corresponds to the
    /// application's current key window. This is useful for adapting content
    /// to the screen's resolution, size, or other properties dynamically.
    ///
    /// - Returns: The `UIScreen` associated with the key window, or `nil` if no key window exists.
    static var current: UIScreen? {
        UIWindow.current?.screen
    }
}
#endif

#if canImport(AppKit) && !targetEnvironment(macCatalyst)
// MARK: - NSApplication Key Window Extension

@available(macOS 10.15, *)
public extension NSApplication {
    /// Retrieves the currently active key window in the application.
    ///
    /// This property returns the main window of the application, which serves
    /// a similar purpose to the key window concept on iOS.
    ///
    /// - Returns: The currently active `NSWindow` if one exists, otherwise `nil`.
    @MainActor
    static var keyWindow: NSWindow? {
        NSApplication.shared.mainWindow
    }
}

// MARK: - Environment Key for Safe Area Insets (macOS)

@available(macOS 10.15, *)
private struct MacOSSafeAreaInsetsKey: EnvironmentKey {
    /// The default value for safe area insets on macOS.
    ///
    /// macOS doesn't have safe areas like iOS, so this returns zero insets.
    static var defaultValue: EdgeInsets {
        EdgeInsets()
    }

    /// Resolves the safe area insets for macOS.
    ///
    /// Since macOS doesn't have safe areas, this always returns zero insets.
    @MainActor
    static func resolveValue() -> EdgeInsets {
        EdgeInsets()
    }
}

// MARK: - Environment Values Extension (macOS)

@available(macOS 10.15, *)
public extension EnvironmentValues {
    /// Provides the safe area insets for macOS as an environment value.
    ///
    /// On macOS, this always returns zero insets since macOS doesn't have safe areas.
    var safeAreaInsets: EdgeInsets {
        get {
            MacOSSafeAreaInsetsKey.defaultValue
        }
    }
}

// MARK: - NSWindow Extensions

@available(macOS 10.15, *)
public extension NSWindow {
    /// Retrieves the current main window in the application.
    ///
    /// This property provides a similar interface to the iOS UIWindow.current property.
    ///
    /// - Returns: The current main `NSWindow`, or `nil` if no such window exists.
    @MainActor
    static var current: NSWindow? {
        NSApplication.shared.mainWindow
    }
}

// MARK: - NSScreen Extensions

@available(macOS 10.15, *)
public extension NSScreen {
    /// Retrieves the current screen associated with the main window.
    ///
    /// This property fetches the `NSScreen` instance that corresponds to the
    /// application's current main window.
    ///
    /// - Returns: The `NSScreen` associated with the main window, or the main screen if no main window exists.
    @MainActor
    static var current: NSScreen? {
        NSWindow.current?.screen ?? NSScreen.main
    }
}
#endif

// MARK: - Cross-platform Window and Application utilities

public struct WindowInfo {
    /// Cross-platform method to check if a key/main window exists
    @MainActor
    public static var hasKeyWindow: Bool {
        #if canImport(UIKit)
        return UIApplication.keyWindow != nil
        #elseif canImport(AppKit) && !targetEnvironment(macCatalyst)
        return NSApplication.keyWindow != nil
        #else
        return false
        #endif
    }
    
    /// Cross-platform method to get safe area insets
    public static var safeAreaInsets: EdgeInsets {
        #if canImport(UIKit)
        return UIApplication.keyWindow?.safeAreaInsets.swiftUiInsets ?? EdgeInsets()
        #elseif canImport(AppKit) && !targetEnvironment(macCatalyst)
        return EdgeInsets() // macOS doesn't have safe areas
        #else
        return EdgeInsets()
        #endif
    }
}
