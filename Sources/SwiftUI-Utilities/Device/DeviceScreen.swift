//
//  DeviceScreen.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 06/01/2025.
//

import UIKit

public extension UIScreen {
    
    // MARK: - Display Corner Radius
    /// Retrieves the corner radius of the display for known device models.
    ///
    //  Acknowledgment:
    //  These values were adapted from https://github.com/kylebshr/ScreenCorners
    //  where a private API `_displayCornerRadius` was used to report these values.
    //
    //  Note: This function depends on `UIDevice.modelName`, which maps device identifiers
    //  to model names. This mapping may not always return a valid model name.
    ///
    /// ### Example Usage:
    /// ```swift
    /// let cornerRadius = UIScreen.displayCornerRadius(defaultValue: 0.0)
    /// print("Corner Radius: \(cornerRadius)")
    /// ```
    ///
    /// - Parameter defaultValue: The value to return if the device display has no corner radius or the model is not recognized. Default is `0.00`.
    /// - Returns: The corner radius of the display for the device, or the default value if unknown.
    static func displayCornerRadius(defaultValue: CGFloat = 0.00) -> CGFloat {
        let device = UIDevice.modelName
        let noSimulator = device.replacingOccurrences(of: "Simulator ", with: "")
        switch noSimulator {
        case "iPhone X", "iPhone XS", "iPhone XS Max", "iPhone 11 Pro", "iPhone 11 Pro Max":
            return 39.0
        case "iPhone XR", "iPhone 11":
            return 41.5
        case "iPhone 12 mini", "iPhone 13 mini":
            return 44.0
        case "iPhone 12", "iPhone 12 Pro", "iPhone 13", "iPhone 13 Pro", "iPhone 14":
            return 47.33
        case "iPhone 12 Pro Max", "iPhone 13 Pro Max", "iPhone 14 Plus":
            return 53.33
        case "iPhone 14 Pro", "iPhone 14 Pro Max", "iPhone 15", "iPhone 15 Plus", "iPhone 15 Pro", "iPhone 15 Pro Max", "iPhone 16", "iPhone 16 Plus":
            return 55.0
        case "iPhone 16 Pro", "iPhone 16 Pro Max":
            return 62.0
        default:
            return defaultValue
        }
    }
    
    // MARK: - Large Screen Check
    /// Determines if the current device has a large screen.
    ///
    /// ### Example Usage:
    /// ```swift
    /// let isLarge = UIScreen.main.isLargeScreen
    /// print("Is Large Screen: \(isLarge)")
    /// ```
    ///
    /// This property returns `true` for devices considered to have large screens, including:
    /// - **iPads** (when in full-screen or regular split-screen mode)
    /// - **Macs**
    /// - **Apple Tvs**
    /// - **CarPlay **
    /// - **Apple Vision devices**
    ///
    /// It returns `false` for:
    /// - **iPhones**
    /// - **iPods**
    /// - **iPads** (when in compact split-screen or slide-over modes)
    /// - Any unspecified or unrecognized user interface idiom.
    ///
    /// The property is useful for differentiating layouts between large and small devices.
    static var isLargeScreen: Bool {
        switch UIDevice.current.userInterfaceIdiom {
        case .unspecified:
            false
        case .phone: // iPhone, iPod Touch, and iPad (Compact Split Screen or Slide Over)
            false
        case .pad: // iPad (Full or Regualr 'Half' Split Screen) and Mac Catalyst
            true
        case .tv:
            true
        case .carPlay:
            true
        case .mac:
            true
        case .vision:
            true
        @unknown default:
            false
        }
    }
}
