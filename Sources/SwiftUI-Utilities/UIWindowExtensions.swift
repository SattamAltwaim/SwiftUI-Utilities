//
//  UIWindowExtensions.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 23/06/2024.
//

import SwiftUI
#if canImport(UIKit)
import UIKit

public extension UIApplication {
    /// Prefer the scene associated with the caller's view in a multiwindow app.
    static var keyWindow: UIWindow? {
        shared.connectedScenes.lazy
            .compactMap { $0 as? UIWindowScene }
            .filter { $0.activationState == .foregroundActive }
            .compactMap(\.keyWindow)
            .first
    }
}

public extension UIWindow {
    static var current: UIWindow? { UIApplication.keyWindow }
}

public extension UIScreen {
    static var current: UIScreen? { UIWindow.current?.windowScene?.screen }
}
#elseif os(macOS)
import AppKit

public extension NSApplication {
    static var keyWindow: NSWindow? { shared.windows.first(where: \.isKeyWindow) }
}

public extension NSWindow {
    static var current: NSWindow? { NSApplication.keyWindow ?? NSApplication.shared.mainWindow }
}

public extension NSScreen {
    @MainActor static var current: NSScreen? { NSWindow.current?.screen ?? NSScreen.main }
}
#endif

public extension EnvironmentValues {
    /// A snapshot of the active window. Use GeometryProxy.safeAreaInsets for a view's local safe area.
    @MainActor var safeAreaInsets: EdgeInsets { WindowInfo.safeAreaInsets }
}

@MainActor
public struct WindowInfo {
    public static var hasKeyWindow: Bool {
        #if canImport(UIKit)
        UIApplication.keyWindow != nil
        #else
        NSApplication.keyWindow != nil
        #endif
    }

    public static var safeAreaInsets: EdgeInsets {
        #if canImport(UIKit)
        guard let window = UIWindow.current else { return EdgeInsets() }
        let insets = window.safeAreaInsets
        let rtl = window.effectiveUserInterfaceLayoutDirection == .rightToLeft
        #else
        guard let view = NSWindow.current?.contentView else { return EdgeInsets() }
        let insets = view.safeAreaInsets
        let rtl = view.userInterfaceLayoutDirection == .rightToLeft
        #endif
        return EdgeInsets(top: insets.top, leading: rtl ? insets.right : insets.left,
                          bottom: insets.bottom, trailing: rtl ? insets.left : insets.right)
    }
}
