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

@available(iOS 17.0, macOS 14.0, *)
public extension View {
    /// Adds a navigation link to the view with customizable navigation styles.
    ///
    /// This modifier simplifies the use of `NavigationLink` while enabling support for new navigation styles,
    /// including zoom on iOS 18 and later. Other platforms and iOS 17 use standard navigation.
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

@available(iOS 17.0, macOS 14.0, *)
private struct NavigationLinkModifier<Destination: View>: ViewModifier {
    let destination: Destination       // The destination view for the navigation link.
    let navigationStyle: NavigationStyle // The navigation style for the link.
    let buttonScale: CGFloat           // The scale effect for the button interaction.
    @Namespace private var matchspace  // Namespace for matching transitions (used with `.zoom`).
    
    func body(content: Content) -> some View {
        #if os(iOS)
        if #available(iOS 18, *), case .zoom(let id) = navigationStyle {
            let source = AnyHashable(id)
            NavigationLink {
                destination.navigationTransition(.zoom(sourceID: source, in: matchspace))
            } label: {
                content.matchedTransitionSource(id: source, in: matchspace)
            }
            .buttonStyle(ScaleButtonStyle(scale: buttonScale))
        } else {
            standardLink(content)
        }
        #else
        standardLink(content)
        #endif
    }

    private func standardLink(_ content: Content) -> some View {
        NavigationLink(destination: destination) { content }
            .buttonStyle(ScaleButtonStyle(scale: buttonScale))
    }
}
