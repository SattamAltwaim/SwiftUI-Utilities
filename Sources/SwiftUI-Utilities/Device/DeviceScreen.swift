//
//  DeviceScreen.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 06/01/2025.
//

import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

public struct DeviceScreen {
    /// Screen corners in points, in the display's native portrait coordinates.
    /// For adaptive SwiftUI clipping, prefer ConcentricRectangle on iOS 26 and later.
    public struct Corners: Equatable, Sendable {
        public let left: CGFloat
        public let right: CGFloat
    }

    static func corners(for identifier: String, nativeSize: CGSize?, defaultValue: CGFloat) -> Corners {
        let radius = DeviceModel.lookup(identifier).radius ?? defaultValue
        if identifier == "iPhone19,4" {
            // Duo's outer panel is asymmetric. The inner panel has four equal corners.
            // Use the physical display, not a resizable window's current width.
            if let nativeSize, min(nativeSize.width, nativeSize.height) == 2007 {
                return Corners(left: 55, right: 55)
            }
            return Corners(left: 8, right: radius)
        }
        return Corners(left: radius, right: radius)
    }

    #if canImport(UIKit)
    @MainActor
    #endif
    public static func displayCornerRadii(defaultValue: CGFloat = 0) -> Corners {
        #if canImport(UIKit)
        let size = UIScreen.current?.nativeBounds.size
        #else
        let size: CGSize? = nil
        #endif
        return corners(for: DeviceInfo.identifier, nativeSize: size, defaultValue: defaultValue)
    }

    /// The larger radius for asymmetric displays. Returns the supplied fallback
    /// for unknown hardware, square displays and Macs with arbitrary monitors.
    #if canImport(UIKit)
    @MainActor
    #endif
    public static func displayCornerRadius(defaultValue: CGFloat = 0) -> CGFloat {
        let corners = displayCornerRadii(defaultValue: defaultValue)
        return max(corners.left, corners.right)
    }

    /// A snapshot for the active window. In a view use its own horizontal size class.
    #if canImport(UIKit)
    @MainActor
    #endif
    public static var isLargeScreen: Bool {
        #if canImport(UIKit)
        if let traits = UIWindow.current?.traitCollection, traits.horizontalSizeClass != .unspecified {
            return traits.horizontalSizeClass == .regular
        }
        switch UIDevice.current.userInterfaceIdiom {
        case .pad, .tv, .carPlay, .mac, .vision: return true
        default: return false
        }
        #else
        return true
        #endif
    }
}

#if canImport(UIKit)
public extension UIScreen {
    static func displayCornerRadius(defaultValue: CGFloat = 0) -> CGFloat {
        DeviceScreen.displayCornerRadius(defaultValue: defaultValue)
    }

    static var isLargeScreen: Bool { DeviceScreen.isLargeScreen }
}
#elseif os(macOS)
public struct ScreenInfo {
    public static func displayCornerRadius(defaultValue: CGFloat = 0) -> CGFloat {
        DeviceScreen.displayCornerRadius(defaultValue: defaultValue)
    }

    public static var isLargeScreen: Bool { DeviceScreen.isLargeScreen }
}
#endif
