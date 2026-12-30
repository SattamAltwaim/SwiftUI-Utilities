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
    let maxWidth: CGFloat
    #if os(iOS)
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    #endif

    func body(content: Content) -> some View {
        #if os(iOS)
        let limit = horizontalSizeClass == .regular ? maxWidth : nil
        #else
        let limit = maxWidth
        #endif
        content
            .frame(maxWidth: limit)
            .containerRelativeFrame(.horizontal)
    }
}
