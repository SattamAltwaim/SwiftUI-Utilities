//
//  RoundedNavigationTitleModifier.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 25/06/2024.
//

#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif
import SwiftUI

// MARK: - Public Extension for Rounded Navigation Title

@available(iOS 13.0, macOS 10.15, *)
public extension View {
    /// Applies a rounded font style to the navigation bar's large title.
    ///
    /// This modifier changes the appearance of the navigation bar's large title
    /// to use a rounded and bold font. It leverages `UINavigationBar` customization
    /// to apply the desired font attributes globally.
    ///
    /// - Returns: A view with a modified navigation bar large title font.
    ///
    /// ### Example Usage:
    /// ```swift
    /// struct ContentView: View {
    ///     var body: some View {
    ///         NavigationStack {
    ///             Text("Hello, SwiftUI!")
    ///                 .roundedNavigationTitle()
    ///                 .navigationTitle("Rounded Title")
    ///         }
    ///     }
    /// }
    /// ```
    func roundedNavigationTitle() -> some View {
        return self.modifier(RoundedNavigationTitleModifier())
    }
}

// MARK: - Private View Modifier for Rounded Navigation Title

@available(iOS 13.0, macOS 10.15, *)
private struct RoundedNavigationTitleModifier: ViewModifier {
    /// Initializes the modifier and applies the rounded font style globally.
    init() {
        #if canImport(UIKit)
        // Retrieve the default font for large titles.
        var titleFont = UIFont.preferredFont(forTextStyle: .largeTitle)
        
        // Attempt to customize the font to a rounded and bold variant.
        titleFont = UIFont(
            descriptor:
                titleFont.fontDescriptor
                    .withDesign(.rounded)? // Apply a rounded design if available.
                    .withSymbolicTraits(.traitBold) // Make the font bold.
                ?? titleFont.fontDescriptor, // Fallback to the original descriptor if customization fails.
            size: titleFont.pointSize // Preserve the original font size.
        )
        
        // Set the customized font as the global style for large titles in the navigation bar.
        UINavigationBar.appearance().largeTitleTextAttributes = [.font: titleFont]
        #elseif canImport(AppKit)
        // On macOS, SwiftUI handles navigation styling differently
        // This modifier will apply SwiftUI-based font styling in the body method
        #endif
    }

    /// Returns the content view with appropriate styling.
    ///
    /// On iOS, this modifier primarily acts by setting global navigation bar attributes,
    /// so the `body` method simply returns the content unchanged.
    /// On macOS, it applies SwiftUI font styling to navigation titles.
    func body(content: Content) -> some View {
        #if canImport(UIKit)
        content
        #elseif canImport(AppKit)
        content
            .navigationTitle(LocalizedStringKey("")) // This allows SwiftUI to handle navigation title styling
            .font(.system(.largeTitle, design: .rounded, weight: .bold))
        #else
        content
        #endif
    }
}

// MARK: - Detailed Comments

/*
1. `roundedNavigationTitle()`:
   - A public extension on `View` to simplify applying the rounded navigation title style.
   - It attaches the `RoundedNavigationTitleModifier` to the view and automatically applies the style.

2. `RoundedNavigationTitleModifier`:
   - A private `ViewModifier` that customizes the global appearance of the navigation bar's large title.
   - Uses UIKit's `UINavigationBar.appearance()` to set font attributes.

3. Key Font Customization:
   - **`UIFont.preferredFont(forTextStyle:)`:**
     - Retrieves the default system font for a specific text style (`.largeTitle` in this case).
   - **`withDesign(.rounded)`:**
     - Applies a rounded font design, available on modern iOS versions.
   - **`withSymbolicTraits(.traitBold)`:**
     - Adds a bold style to the font.

4. Global Styling:
   - The `UINavigationBar.appearance().largeTitleTextAttributes` property allows global customization of navigation bar title styles.
   - The changes apply to all navigation views in the app where this modifier is used.

5. Example Usage:
   - The example demonstrates how to use `roundedNavigationTitle` in a `NavigationView`.
   - When applied, the navigation title adopts a rounded and bold font style.
*/
