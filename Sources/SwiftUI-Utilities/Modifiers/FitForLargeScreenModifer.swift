//
//  FitForLargeScreenModifier.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 12/06/2024.
//

import Foundation
import SwiftUI

// MARK: - Public Extension for Large Screen Adaptation

@available(iOS 17.0, macOS 14.0, *)
public extension View {
    /// Adjusts the maximum width of a view for large screens.
    ///
    /// This modifier limits the width of the view on large screens (e.g., iPads or Macs) while
    /// allowing full-width layouts on smaller screens (e.g., iPhones). It is particularly useful
    /// for creating layouts that look balanced and readable on large displays.
    ///
    /// - Parameter maxWidth: The maximum width for the view on large screens. Default is `500`.
    ///
    /// - Returns: A modified view that adjusts its width based on the device type.
    ///
    /// ### Example Usage:
    /// ```swift
    /// struct ContentView: View {
    ///     var body: some View {
    ///         RoundedButton(.primary, title: "Submit")
    ///             .fitForLargeScreen() // Limit the width only on large screens
    ///             .padding()
    ///     }
    /// }
    /// ```
    func fitForLargeScreen(maxWidth: CGFloat = 500) -> some View {
        return self.modifier(FitForLargeScreenModifier(maxWidth: maxWidth))
    }
}

// MARK: - Private View Modifier for Large Screen Adaptation

@available(iOS 17.0, macOS 14.0, *)
private struct FitForLargeScreenModifier: ViewModifier {
    let maxWidth: CGFloat // The maximum width for large screens.

    func body(content: Content) -> some View {
        content
            .frame(maxWidth: DeviceScreen.isLargeScreen ? maxWidth : nil) // Limit width only on large screens
            .containerRelativeFrame(.horizontal) // Ensure proper layout within the container
    }
}

// MARK: - Detailed Comments

/*
1. `fitForLargeScreen(maxWidth:)`:
   - A public extension on `View` to easily apply the `FitForLargeScreenModifier`.
   - It defaults to a `maxWidth` of `500`, which can be overridden as needed.
   - Example usage demonstrates how to apply the modifier to a rectangular button that
     initially stretches to full width but gets limited to `400` points on large screens.

2. `FitForLargeScreenModifier`:
   - A private `ViewModifier` that adjusts the `maxWidth` of the view's frame dynamically based on the device type.
   - It uses `DeviceScreen.isLargeScreen` to determine if the current device is considered a large screen.

3. Key Components:
   - **`frame(maxWidth:)`:**
     - Sets the maximum width of the view only on large screens. On smaller screens, it allows the view to use the full width.
   - **`containerRelativeFrame(.horizontal)`:**
     - Adjusts the view's position relative to its container, ensuring proper alignment and spacing.

4. Example Usage:
   - The example shows how to use this modifier with a button that:
     - Initially has a maximum width of `.infinity` (full width).
     - Gets constrained to a maximum width of `500` points on large screens (e.g., iPads or Macs).
*/
