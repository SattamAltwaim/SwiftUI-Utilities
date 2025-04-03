//
//  NavigationViewStyle.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 15/01/2025.
//

import SwiftUI

// MARK: - NavigationViewStyle Enum
/// An enumeration defining styles for arranging navigation titles and subtitles.
///
/// This enum provides two distinct styles:
/// - `vertical`: Arranges elements vertically, optionally displaying a symbol.
/// - `horizontal`: Arranges elements horizontally.
/// Each style includes properties for alignment that adjust text and layout dynamically.
///
/// Example usage:
/// ```swift
/// let style = NavigationViewStyle.vertical(symbol: "star.fill")
/// print(style.alignment) // Returns .center
/// ```
@available(iOS 17.0, *)
public enum NavigationViewStyle {
    // MARK: - Cases
    
    /// A vertical layout style with an optional symbol.
    /// - Parameter symbol: An optional `SF Symbol` to display above the title.
    case vertical(symbol: String? = nil)
    
    /// A horizontal layout style for arranging elements in a line.
    case horizontal
    
    // MARK: - Alignment Properties
    
    /// Determines the overall alignment for the style.
    ///
    /// This property defines how the content is aligned in the view.
    /// - Returns:
    ///   - `.center` for `vertical` style.
    ///   - `.leading` for `horizontal` style.
    public var alignment: Alignment {
        switch self {
        case .vertical(_):
            return .center
        case .horizontal:
            return .leading
        }
    }
    
    /// Determines the horizontal alignment for text elements.
    ///
    /// This is particularly useful for aligning multiline text views.
    /// - Returns:
    ///   - `.center` for `vertical` style.
    ///   - `.leading` for `horizontal` style.
    public var horizontalAlignment: HorizontalAlignment {
        switch self {
        case .vertical(_):
            return .center
        case .horizontal:
            return .leading
        }
    }
    
    /// Determines the text alignment for displayed titles and subtitles.
    ///
    /// This ensures consistent alignment between title and subtitle text.
    /// - Returns:
    ///   - `.center` for `vertical` style.
    ///   - `.leading` for `horizontal` style.
    public var textAlignment: TextAlignment {
        switch self {
        case .vertical(_):
            return .center
        case .horizontal:
            return .leading
        }
    }
}
