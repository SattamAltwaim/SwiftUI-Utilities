//
//  ButtonType.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 06/01/2025.
//

import SwiftUI

// MARK: - ButtonType Enum for Styling Buttons
/// A SwiftUI enum to define consistent button styles throughout the app.
///
/// `ButtonType` provides various pre-defined styles for buttons,
/// as well as a `custom` option for developers to specify their own foreground and background styles.
///
/// ### Key Visual Decisions:
/// 1. **Predefined Styles**:
///    - Helps maintain visual consistency across the app.
///    - Ensures that commonly used styles (like primary or secondary buttons) are reusable and standardized.
/// 2. **Customizable Option**:
///    - Allows flexibility for unique buttons that don’t fit the standard styles.
///    - Gives developers control over the foreground and background visuals.
/// 3. **State Handling**:
///    - Each style adapts to its availability (`enabled` or `disabled`) by switching between predefined and fallback colors.
///    - Ensures disabled buttons look distinct without being completely invisible.
@available(iOS 15.0, *)
public enum ButtonType {
    case primary          // For primary call-to-action buttons with a prominent look.
    case secondary        // For less prominent actions, often secondary or alternative choices.
    case material         // For buttons using the `Material` background style.
    case clear            // For transparent or text-only buttons.
    case custom(_ foreground: any ShapeStyle, _ background: any ShapeStyle) // Fully customizable style.

    // MARK: - Foreground Style
    /// Determines the foreground color or style (text/icon color) for each button type.
    ///
    /// ### Visual Choices:
    /// - **Primary Buttons**:
    ///   - Use `Color.invertedPrimary` for high contrast against the background.
    ///   - Ensures that the primary button text is always readable.
    /// - **Secondary Buttons**:
    ///   - Use the default `Color.primary` for simplicity and consistency.
    /// - **Material Buttons**:
    ///   - Use `Color.primary` to keep the text consistent with other UI elements.
    /// - **Clear Buttons**:
    ///   - Use `TintShapeStyle()` to dynamically match the app's accent color.
    /// - **Custom Buttons**:
    ///   - Use the developer-provided foreground style for flexibility.
    private var foregroundStyle: AnyShapeStyle {
        switch self {
        case .primary:
            return AnyShapeStyle(Color.invertedPrimary)
        case .secondary:
            return AnyShapeStyle(Color.primary)
        case .material:
            return AnyShapeStyle(Color.primary)
        case .clear:
            return AnyShapeStyle(TintShapeStyle())
        case .custom(let foregroundStyle, _):
            return AnyShapeStyle(foregroundStyle)
        }
    }
    
    // MARK: - Background Style
    /// Determines the background color or style for each button type.
    ///
    /// ### Visual Choices:
    /// - **Primary Buttons**:
    ///   - Use `TintShapeStyle()` for a bold, highlighted appearance.
    ///   - Keeps the primary button visually distinct and attention-grabbing.
    /// - **Secondary Buttons**:
    ///   - Use `Color.secondaryBackground` to create a subtle contrast with the app's background.
    ///   - Makes secondary buttons less visually dominant while still identifiable.
    /// - **Material Buttons**:
    ///   - Use `.ultraThinMaterial` for a frosted glass-like effect.
    ///   - Works well in modern UIs, especially for light, translucent overlays.
    /// - **Clear Buttons**:
    ///   - Use `Color.clear` to make the button visually blend with the background.
    ///   - Ideal for icon-only or inline text buttons.
    /// - **Custom Buttons**:
    ///   - Use the developer-provided background style for flexibility.
    private var backgroundStyle: AnyShapeStyle {
        switch self {
        case .primary:
            return AnyShapeStyle(TintShapeStyle())
        case .secondary:
            return AnyShapeStyle(Color.secondaryBackground)
        case .material:
            return AnyShapeStyle(.ultraThinMaterial)
        case .clear:
            return AnyShapeStyle(Color.clear)
        case .custom(_, let backgroundStyle):
            return AnyShapeStyle(backgroundStyle)
        }
    }
    
    // MARK: - Adaptive Foreground Style
    /// Retrieves the foreground style based on the button's availability state.
    ///
    /// ### Visual Choices:
    /// - Enabled Buttons:
    ///   - Use the predefined `foregroundStyle` to match the button's type.
    /// - Disabled Buttons:
    ///   - Use `Color.secondary` for a grayed-out look.
    ///   - Ensures disabled buttons remain visible but clearly inactive.
    ///
    /// - Parameter isAvailable: Indicates whether the button is enabled or disabled.
    /// - Returns: An adaptive `AnyShapeStyle` for the button's foreground.
    public func foreground(_ isAvailable: Bool) -> AnyShapeStyle {
        return isAvailable ? foregroundStyle : AnyShapeStyle(Color.secondary)
    }
    
    // MARK: - Adaptive Background Style
    /// Retrieves the background style based on the button's availability state.
    ///
    /// ### Visual Choices:
    /// - Enabled Buttons:
    ///   - Use the predefined `backgroundStyle` to match the button's type.
    /// - Disabled Buttons:
    ///   - Use `Color.secondaryBackground` for a muted appearance.
    ///   - Maintains visual hierarchy while making the button non-interactive.
    ///
    /// - Parameter isAvailable: Indicates whether the button is enabled or disabled.
    /// - Returns: An adaptive `AnyShapeStyle` for the button's background.
    public func background(_ isAvailable: Bool) -> AnyShapeStyle {
        return isAvailable ? backgroundStyle : AnyShapeStyle(Color.secondaryBackground)
    }
}
