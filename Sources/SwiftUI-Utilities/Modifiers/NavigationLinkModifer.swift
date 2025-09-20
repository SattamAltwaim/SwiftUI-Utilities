//
//  NavigationLinkModifier.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 04/12/2024.
//

import SwiftUI

// MARK: - Navigation Style Enum

/// Defines the navigation style for transitioning to a destination view.
///
/// - `zoom(id:)`: Creates a zoom transition for a hero-like animation.
///    - Requires an `id` of a type conforming to `Hashable` to match the source and destination views.
/// - `automatic`: Uses the default navigation style provided by SwiftUI.
public enum NavigationStyle {
    case zoom(id: any Hashable)
    case automatic
}

// MARK: - Public Extension for Navigation Link Simplification

@available(iOS 18.0, macOS 15.0, *)
public extension View {
    /// Adds a navigation link to the view with customizable navigation styles.
    ///
    /// This modifier simplifies the use of `NavigationLink` while enabling support for new navigation styles,
    /// such as the `zoom` style introduced in iOS 18 for hero-like animations.
    ///
    /// - Parameters:
    ///   - destination: The view to navigate to when the link is activated.
    ///   - style: The navigation style. Default is `.automatic`.
    ///   - buttonScale: The scaling factor for the navigation button's interaction effect. Default is `0.75`.
    ///
    /// - Returns: A modified view that acts as a navigation link to the specified destination.
    ///
    /// ### Example Usage:
    /// ```swift
    /// struct ContentView: View {
    ///     @Namespace private var animationNamespace
    ///
    ///     var body: some View {
    ///         NavigationStack {
    ///             VStack {
    ///                 RoundedButton(.primary, title: "Next")
    ///                     .navigationLink(to: DestinationView(), style: .zoom(id: "uniqueID"))
    ///             }
    ///             .navigationTitle("Home")
    ///         }
    ///     }
    /// }
    ///
    /// struct DestinationView: View {
    ///     var body: some View {
    ///         Text("Destination")
    ///             .frame(width: 200, height: 200)
    ///             .background(Color.red)
    ///             .cornerRadius(10)
    ///     }
    /// }
    /// ```
    func navigationLink<Destination: View>(to destination: Destination, style: NavigationStyle = .automatic, buttonScale: CGFloat = 0.75) -> some View {
        self.modifier(NavigationLinkModifier(destination: destination, navigationStyle: style, buttonScale: buttonScale))
    }
}

// MARK: - Private View Modifier for Navigation Link

@available(iOS 18.0, macOS 15.0, *)
private struct NavigationLinkModifier<Destination: View>: ViewModifier {
    let destination: Destination       // The destination view for the navigation link.
    let navigationStyle: NavigationStyle // The navigation style for the link.
    let buttonScale: CGFloat           // The scale effect for the button interaction.
    @Namespace private var matchspace  // Namespace for matching transitions (used with `.zoom`).
    
    func body(content: Content) -> some View {
        switch navigationStyle {
        case .zoom(let id):
            // Creates a navigation link with a zoom transition for hero-like animations.
            #if os(iOS)
            NavigationLink(destination: destination.navigationTransition(.zoom(sourceID: id, in: matchspace))) {
                AnyView(content.matchedTransitionSource(id: id, in: matchspace))
            }
            .buttonStyle(ScaleButtonStyle(scale: buttonScale)) // Adds a scaling effect on interaction.
            #else
            // Zoom transitions are not available on macOS, fall back to automatic
            NavigationLink(destination: destination) {
                content
            }
            .buttonStyle(ScaleButtonStyle(scale: buttonScale)) // Adds a scaling effect on interaction.
            #endif
        case .automatic:
            // Creates a default navigation link with no custom transition.
            NavigationLink(destination: destination) {
                content
            }
            .buttonStyle(ScaleButtonStyle(scale: buttonScale)) // Adds a scaling effect on interaction.
        }
    }
}

// MARK: - Detailed Comments

/*
 1. `NavigationStyle`:
 - Defines the type of navigation transition.
 - Includes `zoom(id:)` for hero-like animations and `automatic` for default transitions.
 
 2. `navigationLink(to:style:buttonScale:)`:
 - A public extension on `View` to simplify adding navigation links.
 - Automatically applies the specified navigation style and button interaction scaling.
 
 3. `NavigationLinkModifier`:
 - A private `ViewModifier` that implements the logic for applying navigation links.
 - Handles both `zoom` transitions and default navigation links.
 
 4. Key Components:
 - **`@Namespace`**:
 - Used for matching transitions between the source and destination views during a zoom animation.
 - **`ScaleButtonStyle`**:
 - A custom button style that adds a scaling effect when the button is pressed.
 
 5. Example Usage:
 - Demonstrates how to add a navigation link with a zoom animation to a rectangular button.
 - Uses a `@Namespace` to enable the zoom effect between the source and destination views.
 
 6. Use Case:
 - This modifier eliminates boilerplate code when creating navigation links.
 - Supports advanced navigation transitions introduced in iOS 18, like the zoom transition.
 */
