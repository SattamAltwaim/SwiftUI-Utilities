//
//  ButtonExtension.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 06/01/2025.
//

import SwiftUI

// MARK: - Extension for reusable button functionality
/// A SwiftUI extension for adding reusable button functionality with a scaling effect.
///
/// This extension simplifies applying a custom button style to any `View`.
/// It includes a scaling animation and optional haptic feedback, enhancing the interactivity and user experience.
///
/// ### Visual Decisions:
/// 1. **Scaling Effect**:
///    - Provides a subtle animation when the button is pressed, giving a tactile feel.
///    - The scaling factor (`0.75` by default) creates a noticeable yet unobtrusive effect.
/// 2. **Reusable Design**:
///    - Designed as an extension to `View`, making it accessible and flexible for any SwiftUI element.
///    - Encourages consistency in button behavior across the app.
/// 3. **Role Parameter**:
///    - Supports `ButtonRole` (e.g., `.destructive` or `.cancel`) for semantic clarity and accessibility.
///
/// Example Usage:
/// ```swift
/// Text("Tap Me")
///     .padding()
///     .button(scale: 0.85) {
///         print("Button tapped!")
///     }
/// ```
/// This example demonstrates how any `View` can be turned into a button with a scaling effect.
@available(iOS 17.0, *)
public extension View {
    /// Adds a custom button style to any `View` with a scaling effect.
    ///
    /// - Parameters:
    ///   - scale: The scaling factor applied when the button is pressed. Default is `0.75`.
    ///   - role: Optional `ButtonRole` to indicate the button's purpose (e.g., `.destructive`, `.cancel`).
    ///   - action: Closure to execute when the button is tapped.
    /// - Returns: A `View` styled as a button with the scaling effect.
    @ViewBuilder func button(scale: CGFloat = 0.75, role: ButtonRole? = nil, _ action: @escaping () -> Void) -> some View {
        Button(role: role, action: action) {
            self // The view itself acts as the button's content.
        }
        .buttonStyle(ScaleButtonStyle(scale: scale)) // Apply custom scaling button style.
    }
}
