//
//  Text.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 19/06/2024.
//

import Foundation
import SwiftUI

// MARK: - Generate Emoji Flag for a Country Code
/// Converts a two-letter country code (ISO 3166-1 alpha-2) into a flag emoji.
///
/// This function takes a two-letter country code, validates it, and generates
/// a flag emoji by calculating the Unicode scalar values for the regional indicator symbols.
///
/// - Parameter countryCode: A two-letter string representing the country code.
/// - Returns: A string containing the flag emoji, or an empty string if the input is invalid.
///
/// - Example:
///   ```swift
///   flagEmoji(for: "US") // Returns "🇺🇸"
///   flagEmoji(for: "DE") // Returns "🇩🇪"
///   flagEmoji(for: nil)  // Returns ""
///   flagEmoji(for: "XYZ") // Returns ""
///   ```
public func flagEmoji(for countryCode: String?) -> String {
    // Ensure the input is non-nil, exactly two characters long, and uppercase.
    guard let countryCode = countryCode, countryCode.count == 2 else {
        return "" // Return an empty string for invalid input.
    }
    
    // Unicode base for regional indicator symbols (A = U+1F1E6, Z = U+1F1FF).
    let base: UInt32 = 127397
    var flagString = ""

    // Iterate through each character in the country code.
    for scalar in countryCode.uppercased().unicodeScalars {
        // Calculate the Unicode scalar value for the flag emoji.
        guard let unicodeScalar = UnicodeScalar(base + scalar.value) else {
            return "" // Return an empty string if calculation fails.
        }
        // Append the calculated Unicode scalar to the flag string.
        flagString.unicodeScalars.append(unicodeScalar)
    }

    // Return the generated flag emoji.
    return flagString
}

// MARK: - Map Text Style to Font Size
/// Retrieves the font size for a given `Font.TextStyle`.
///
/// This function maps common SwiftUI `Font.TextStyle` values to their respective
/// font sizes, making it easier to work with dynamic typography in custom UI elements.
///
/// - Parameter style: A `Font.TextStyle` value representing the desired text style.
/// - Returns: A `CGFloat` value representing the corresponding font size.
///
/// - Example:
///   ```swift
///   fontSize(.largeTitle) // Returns 34
///   fontSize(.headline)   // Returns 17
///   fontSize(.caption2)   // Returns 11
///   ```
@available(iOS 14.0, *)
public func fontSize(_ style: Font.TextStyle) -> CGFloat {
    // Dictionary mapping `Font.TextStyle` values to their corresponding font sizes.
    let table: [Font.TextStyle: CGFloat] = [
        .largeTitle : 34, // Large, bold title for prominent headers.
        .title      : 28, // Slightly smaller title text.
        .title2     : 22, // Secondary title style.
        .title3     : 20, // Tertiary title style.
        .headline   : 17, // Bold text for headings.
        .body       : 17, // Regular body text.
        .callout    : 16, // Callout text for annotations.
        .subheadline: 15, // Text slightly smaller than body text.
        .footnote   : 13, // Smallest text for additional details.
        .caption    : 12, // Caption text for labels or small UI components.
        .caption2   : 11  // Smaller caption text for less prominent labels.
    ]
    
    // Attempt to retrieve the font size corresponding to the given text style.
    guard let size = table[style] else {
        // Log an error message if the provided text style is not found in the table.
        print("[SwiftUI-Utilities] fontSize() failure: Unknown font size for \(style). Defaulting to 17. Please report this error.")
        // Return a default font size of 17 if the text style is unknown.
        return 17
    }

    // Return the successfully retrieved font size.
    return size
}

// MARK: - Date Formatting Utility
/// Formats a `Date` instance into a string based on a given format.
///
/// This function utilizes a `DateFormatter` to convert a `Date` object
/// into a string representation using the specified format string.
///
/// - Parameter format: A string representing the desired date format (e.g., `"yyyy-MM-dd"`).
/// - Returns: A formatted string representation of the date.
///
/// - Example:
///   ```swift
///   let date = Date()
///   let formatted = date.format("yyyy-MM-dd") // Returns "2025-02-01" (example)
///   ```
public extension Date {
    func format(_ format: String) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        return formatter.string(from: self)
    }
}
