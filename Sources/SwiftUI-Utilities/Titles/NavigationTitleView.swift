//
//  NavigationTitleView.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 15/01/2025.
//

import SwiftUI

// MARK: - NavigationTitleView
/// A reusable SwiftUI view for displaying navigation titles and subtitles.
///
/// This view supports both `vertical` and `horizontal` styles defined in `NavigationViewStyle`.
/// It can display a main title, an optional subtitle, and an optional `SF Symbol`.
/// Styling options include customizable text colors for primary and secondary text.
///
/// Example usage:
/// ```swift
/// NavigationTitleView(
///     style: .vertical(symbol: "star.fill"),
///     title: "Main Title",
///     subtitle: "Subtitle",
///     primaryColor: .blue,
///     secondaryColor: .gray
/// )
/// ```
@available(iOS 17.0, *)
public struct NavigationTitleView: View {
    // MARK: - Properties
    
    /// The style for the navigation view (vertical or horizontal).
    var style: NavigationViewStyle
    
    /// The main title of the navigation view.
    var title: LocalizedStringKey
    
    /// An optional subtitle displayed below the main title.
    var subtitle: LocalizedStringKey?
    
    /// The primary color used for the main title text.
    var primaryColor: Color
    
    /// The secondary color used for the subtitle text.
    var secondaryColor: Color
    
    // MARK: - Initializer
    /// Initializes a new `NavigationTitleView` instance.
    /// - Parameters:
    ///   - style: The style for the navigation view (default is `.horizontal`).
    ///   - title: The main title of the navigation view.
    ///   - subtitle: An optional subtitle displayed below the main title (default is `nil`).
    ///   - primaryColor: The primary color used for the main title text (default is `.primary`).
    ///   - secondaryColor: The secondary color used for the subtitle text (default is `.secondary`).
    public init(
        _ style: NavigationViewStyle = .horizontal,
        title: LocalizedStringKey,
        subtitle: LocalizedStringKey? = nil,
        primaryColor: Color = .primary,
        secondaryColor: Color = .secondary
    ) {
        self.style = style
        self.title = title
        self.subtitle = subtitle
        self.primaryColor = primaryColor
        self.secondaryColor = secondaryColor
    }
    
    // MARK: - Body
    /// The body property defines the view's content and layout.
    ///
    /// This view consists of:
    /// - An optional `SF Symbol` icon for the vertical style.
    /// - A main title text.
    /// - An optional subtitle text.
    ///
    /// Alignment and styling are determined dynamically based on the selected `NavigationViewStyle`.
    public var body: some View {
        VStack(alignment: style.horizontalAlignment) {
            // Conditionally display the symbol for vertical style if provided.
            if case .vertical(symbol: let symbol) = style, let symbol {
                Image(systemName: symbol)
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(TintShapeStyle(), TintShapeStyle().secondary, TintShapeStyle().tertiary)
                    .frame(height: 76) // Fixed height for consistent layout.
                    .padding(.vertical, 8) // Add vertical spacing around the symbol.
            }
            
            // Display the main title with customizable font and color.
            Text(title)
                .font(.largeTitle) // Use a large font for prominence.
                .fontWeight(.bold) // Bold font for emphasis.
                .foregroundStyle(primaryColor) // Apply the primary color.
                .minimumScaleFactor(0.7) // Allow text scaling for small screens.
            
            // Conditionally display the subtitle if provided.
            if let subtitle = subtitle {
                Text(subtitle)
                    .font(.subheadline) // Smaller font for secondary information.
                    .fontWeight(.medium) // Medium font weight for readability.
                    .foregroundStyle(secondaryColor) // Apply the secondary color.
            }
        }
        .multilineTextAlignment(style.textAlignment) // Align text based on style.
        .frame(maxWidth: .infinity, alignment: style.alignment) // Full-width alignment.
    }
}
