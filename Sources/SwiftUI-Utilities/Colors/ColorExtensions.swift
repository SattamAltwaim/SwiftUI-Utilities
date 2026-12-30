//
//  ColorExtensions.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 11/01/2025.
//

#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif
import SwiftUI

@available(iOS 13.0, macOS 10.15, *)
public extension Color {
    static var invertedPrimary: Color {
        return Color("inverted", bundle: Bundle.module)
    }
    static var primaryBackground: Color {
        return Color("background1", bundle: Bundle.module)
    }
    static var secondaryBackground: Color {
        return Color("background2", bundle: Bundle.module)
    }
    static var tertiaryBackground: Color {
        return Color("background3", bundle: Bundle.module)
    }
}

// MARK: - Color Components Extraction

@available(iOS 14.0, *)
fileprivate extension Color {
    /// Extracts the color components (red, green, blue, alpha) from a `Color` instance.
    ///
    /// This method attempts to convert the `Color` into its equivalent `UIColor` representation
    /// and then retrieves the RGBA components. Note that the `Color` must be in an RGB-compatible format;
    /// HSB (hue, saturation, brightness) colors are not supported.
    ///
    /// ### Example Usage:
    /// ```swift
    /// if let components = Color.red.colorComponents {
    ///     print("Red: \(components.red), Green: \(components.green), Blue: \(components.blue), Alpha: \(components.alpha)")
    /// }
    /// ```
    var colorComponents: (red: CGFloat, green: CGFloat, blue: CGFloat, alpha: CGFloat)? {
        var r: CGFloat = 0
        var g: CGFloat = 0
        var b: CGFloat = 0
        var a: CGFloat = 0
        
        // Convert `Color` to platform color and extract RGBA components
        #if canImport(UIKit)
        guard UIColor(self).getRed(&r, green: &g, blue: &b, alpha: &a) else {
            // Ensure the color is RGB-compatible; otherwise, return nil
            return nil
        }
        #elseif canImport(AppKit)
        let nsColor = NSColor(self)
        guard let rgbColor = nsColor.usingColorSpace(.sRGB) else {
            return nil
        }
        rgbColor.getRed(&r, green: &g, blue: &b, alpha: &a)
        #endif
        
        return (r, g, b, a)
    }
}

// MARK: - Codable Conformance for Color

@available(iOS 14.0, *)
extension Color: @retroactive Codable {
    /// Keys used for encoding and decoding `Color` objects.
    enum CodingKeys: String, CodingKey {
        case red, green, blue, alpha
    }
    
    /// Decodes a `Color` object from its encoded RGBA values.
    ///
    /// ### Example Usage:
    /// ```swift
    /// let json = """
    /// {
    ///     "red": 1.0,
    ///     "green": 0.0,
    ///     "blue": 0.0
    /// }
    /// """.data(using: .utf8)!
    ///
    /// let decoder = JSONDecoder()
    /// let color = try decoder.decode(Color.self, from: json)
    /// print(color)
    /// ```
    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let r = try container.decode(Double.self, forKey: .red)
        let g = try container.decode(Double.self, forKey: .green)
        let b = try container.decode(Double.self, forKey: .blue)
        
        let a = try container.decodeIfPresent(Double.self, forKey: .alpha) ?? 1
        self.init(red: r, green: g, blue: b, opacity: a)
    }
    
    /// Encodes a `Color` object into its RGBA values.
    ///
    /// ### Example Usage:
    /// ```swift
    /// let color = Color.red
    /// let encoder = JSONEncoder()
    /// let jsonData = try encoder.encode(color)
    /// print(String(data: jsonData, encoding: .utf8)!)
    /// ```
    public func encode(to encoder: Encoder) throws {
        guard let colorComponents = self.colorComponents else {
            throw EncodingError.invalidValue(self, .init(codingPath: encoder.codingPath, debugDescription: "Cannot resolve RGB components"))
        }
        
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        try container.encode(colorComponents.red, forKey: .red)
        try container.encode(colorComponents.green, forKey: .green)
        try container.encode(colorComponents.blue, forKey: .blue)
        if colorComponents.alpha != 1 {
            try container.encode(colorComponents.alpha, forKey: .alpha)
        }
    }
}

// MARK: - Hexadecimal Conversion

@available(iOS 13.0, macOS 10.15, *)
public extension Color {
    /// Initializes a `Color` from a hexadecimal string.
    ///
    /// This initializer supports both 6-digit and 8-digit hexadecimal formats.
    /// - A 6-digit format (`RRGGBB`) assumes full opacity.
    /// - An 8-digit format (`RRGGBBAA`) includes alpha (opacity) information.
    ///
    /// ### Example Usage:
    /// ```swift
    /// let color = Color(hex: "#FF5733")
    /// print(color)
    /// ```
    ///
    /// - Parameter hex: The hexadecimal color string. Can include a leading `#`.
    init?(hex: String) {
        var digits = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        if digits.first == "#" { digits.removeFirst() }
        let length = digits.count
        guard digits.allSatisfy(\.isHexDigit), let rgb = UInt64(digits, radix: 16) else { return nil }
        let r, g, b: CGFloat
        var a: CGFloat = 1

        if length == 6 {
            // Extract RGB components
            r = CGFloat((rgb & 0xFF0000) >> 16) / 255.0
            g = CGFloat((rgb & 0x00FF00) >> 8) / 255.0
            b = CGFloat(rgb & 0x0000FF) / 255.0
        } else if length == 8 {
            // Extract RGBA components
            r = CGFloat((rgb & 0xFF000000) >> 24) / 255.0
            g = CGFloat((rgb & 0x00FF0000) >> 16) / 255.0
            b = CGFloat((rgb & 0x0000FF00) >> 8) / 255.0
            a = CGFloat(rgb & 0x000000FF) / 255.0
        } else {
            return nil
        }
        
        self.init(red: r, green: g, blue: b, opacity: a)
    }
}

@available(iOS 14.0, *)
public extension Color {
    /// Converts a `Color` to its hexadecimal representation.
    ///
    /// If the color includes alpha, the result will be an 8-digit hexadecimal string; otherwise, it will be 6 digits.
    ///
    /// ### Example Usage:
    /// ```swift
    /// let color = Color.red
    /// print(color.hex()) // Output: "FF0000"
    /// ```
    ///
    /// - Returns: A hexadecimal string representation of the color.
    func hex() -> String? {
        guard let values = colorComponents else { return nil }
        var components = [values.red, values.green, values.blue]
        if values.alpha < 1 { components.append(values.alpha) }
        return components.map { component in
            String(format: "%02X", Int((min(1, max(0, component)) * 255).rounded()))
        }.joined()
    }
}

// MARK: - Dark and Light Mode Color Variants

@available(iOS 14.0, *)
public extension Color {

    /// Resolve dynamic SwiftUI colors under the requested color scheme.
    var darkAppearance: Color { resolved(in: .dark) }
    var lightAppearance: Color { resolved(in: .light) }

    private func resolved(in scheme: ColorScheme) -> Color {
        var environment = EnvironmentValues()
        environment.colorScheme = scheme
        return Color(resolve(in: environment))
    }
}
