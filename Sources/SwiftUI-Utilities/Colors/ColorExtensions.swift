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
extension Color: Codable {
    /// Keys used for encoding and decoding `Color` objects.
    enum CodingKeys: String, CodingKey {
        case red, green, blue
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
        
        self.init(red: r, green: g, blue: b)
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
            return
        }
        
        var container = encoder.container(keyedBy: CodingKeys.self)
        
        try container.encode(colorComponents.red, forKey: .red)
        try container.encode(colorComponents.green, forKey: .green)
        try container.encode(colorComponents.blue, forKey: .blue)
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
        var hexSanitized = hex.trimmingCharacters(in: .whitespacesAndNewlines)
        hexSanitized = hexSanitized.replacingOccurrences(of: "#", with: "")
        
        var rgb: UInt64 = 0
        var r: CGFloat = 0.0
        var g: CGFloat = 0.0
        var b: CGFloat = 0.0
        var a: CGFloat = 1.0
        
        let length = hexSanitized.count
        
        guard Scanner(string: hexSanitized).scanHexInt64(&rgb) else { return nil }
        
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
        #if canImport(UIKit)
        let uic = UIColor(self)
        guard let components = uic.cgColor.components, components.count >= 3 else {
            return nil
        }
        #elseif canImport(AppKit)
        let nsColor = NSColor(self)
        guard let rgbColor = nsColor.usingColorSpace(.sRGB),
              let components = rgbColor.cgColor.components, components.count >= 3 else {
            return nil
        }
        #else
        return nil
        #endif
        let r = Float(components[0])
        let g = Float(components[1])
        let b = Float(components[2])
        var a = Float(1.0)
        
        if components.count >= 4 {
            a = Float(components[3])
        }
        
        if a != Float(1.0) {
            return String(format: "%02lX%02lX%02lX%02lX", lroundf(r * 255), lroundf(g * 255), lroundf(b * 255), lroundf(a * 255))
        } else {
            return String(format: "%02lX%02lX%02lX", lroundf(r * 255), lroundf(g * 255), lroundf(b * 255))
        }
    }
}

// MARK: - Dark and Light Mode Color Variants

@available(iOS 14.0, *)
public extension Color {

    /// A computed property that returns the dark-mode variant of the `Color`.
    ///
    /// This resolves the equivalent `UIColor` against a dark appearance and returns its equivalent `Color`.
    ///
    /// ### Example Usage:
    /// ```swift
    /// let darkRed = Color.red.darkAppearance
    /// ```
    ///
    /// - Returns: A `Color` adapted for dark mode.
    var darkAppearance: Color {
        #if canImport(UIKit)
        let darkColor = UIColor(self).resolvedColor(with: UITraitCollection(userInterfaceStyle: .dark))
        return Color(darkColor)
        #elseif canImport(AppKit)
        // On macOS, we don't have dynamic appearance resolution like iOS
        // Return the original color as fallback
        return self
        #else
        return self
        #endif
    }

    /// A computed property that returns the light-mode variant of the `Color`.
    ///
    /// This resolves the equivalent `UIColor` against a light appearance and returns its equivalent `Color`.
    ///
    /// ### Example Usage:
    /// ```swift
    /// let lightRed = Color.red.lightAppearance
    /// ```
    ///
    /// - Returns: A `Color` adapted for light mode.
    var lightAppearance: Color {
        #if canImport(UIKit)
        let lightColor = UIColor(self).resolvedColor(with: UITraitCollection(userInterfaceStyle: .light))
        return Color(lightColor)
        #elseif canImport(AppKit)
        // On macOS, we don't have dynamic appearance resolution like iOS
        // Return the original color as fallback
        return self
        #else
        return self
        #endif
    }
}
