//
//  Titles.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 22/06/2024.
//

import SwiftUI

// MARK: - SectionTitle View
/// A reusable SwiftUI view for displaying section titles with optional icons.
///
/// This view is designed to create consistent section headers with optional icons,
/// custom fonts, and flexible alignment. The `SectionTitle` struct simplifies the
/// process of creating headers, ensuring a unified style across your app.
@available(iOS 14.0, *)
public struct SectionTitle: View {
    // MARK: - Properties

    /// The localized string key representing the section's title.
    /// Use this to support localization in your app.
    var title: LocalizedStringKey

    /// An optional symbol name for a `SF Symbol` icon to display alongside the title.
    /// If `nil`, no icon will be displayed.
    var symbol: String?

    /// The font to use for the title text. Defaults to `.title2.weight(.bold)`.
    var font: Font

    /// The alignment for the entire title view. Defaults to `.leading`.
    var alignment: Alignment

    // MARK: - Initializer
    /// Initializes a new instance of `SectionTitle`.
    ///
    /// - Parameters:
    ///   - title: The localized string key for the section's title.
    ///   - symbol: An optional SF Symbol name to display next to the title (default: `nil`).
    ///   - font: The font style for the title text (default: `.title2.weight(.bold)`).
    ///   - alignment: The alignment of the title and icon (default: `.leading`).
    public init(
        title: LocalizedStringKey,
        symbol: String? = nil,
        font: Font = .title2.weight(.bold),
        alignment: Alignment = .leading
    ) {
        self.title = title
        self.symbol = symbol
        self.font = font
        self.alignment = alignment
    }

    // MARK: - Body
    /// The body property defines the view's content and layout.
    ///
    /// This view consists of:
    /// - An optional `SF Symbol` icon.
    /// - A `Text` view for the title.
    /// - Horizontal stacking of the icon and title.
    /// - Full width with customizable alignment.
    public var body: some View {
        HStack {
            // Conditionally display the symbol if it's provided.
            if let symbol {
                Image(systemName: symbol)
            }
            // Display the title text.
            Text(title)
        }
        .font(font) // Apply the specified font to both the icon and text.
        .frame(maxWidth: .infinity, alignment: alignment) // Ensure full-width alignment.
    }
}
