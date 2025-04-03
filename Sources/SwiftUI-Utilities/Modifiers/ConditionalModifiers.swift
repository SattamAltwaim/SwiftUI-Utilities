//
//  ConditionalModifiers.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 02/02/2025.
//

import SwiftUI

// MARK: - Conditional Modifiers
// These extensions provide reusable conditional view modifiers for SwiftUI.
// They allow applying transformations based on conditions or optional values.

@available(iOS 13.0, *)
public extension View {
    
    // MARK: - Simple Conditional Modifier
    /// Applies a transformation to a view only if the given condition is true.
    ///
    /// - Parameters:
    ///   - condition: A Boolean condition that determines if the transformation should be applied.
    ///   - transform: A closure that modifies the view when the condition is met.
    ///
    /// - Example Usage:
    ///   ```swift
    ///   Text("Hello, world!")
    ///       .if(true) { $0.foregroundColor(.red) }
    ///   ```
    @ViewBuilder
    func `if`<Content: View>(_ condition: Bool, transform: (Self) -> Content) -> some View {
        if condition {
            transform(self)
        } else {
            self
        }
    }
    
    // MARK: - Optional Value Conditional Modifier
    /// Applies a transformation to a view if a non-optional value exists.
    ///
    /// - Parameters:
    ///   - value: An optional value that determines if the transformation should be applied.
    ///   - transform: A closure that modifies the view when the optional value is not nil.
    ///
    /// - Example Usage:
    ///   ```swift
    ///   let username: String? = "Sattam"
    ///   Text("Guest")
    ///       .ifLet(username) { text, name in text.text(name) }
    ///   ```
    @ViewBuilder
    func ifLet<T, Content: View>(_ value: T?, transform: (Self, T) -> Content) -> some View {
        if let unwrapped = value {
            transform(self, unwrapped)
        } else {
            self
        }
    }
    
    // MARK: - Conditional Transformation with Else Case
    /// Applies one transformation if a condition is true, otherwise applies an alternative transformation.
    ///
    /// - Parameters:
    ///   - condition: A Boolean value that determines which transformation to apply.
    ///   - ifTransform: A closure that modifies the view when the condition is true.
    ///   - elseTransform: A closure that modifies the view when the condition is false.
    ///
    /// - Example Usage:
    ///   ```swift
    ///   Text("Mode")
    ///       .ifElse(true, ifTransform: { $0.foregroundColor(.green) }, elseTransform: { $0.foregroundColor(.gray) })
    ///   ```
    @ViewBuilder
    func ifElse<TrueContent: View, FalseContent: View>(
        _ condition: Bool,
        ifTransform: (Self) -> TrueContent,
        elseTransform: (Self) -> FalseContent
    ) -> some View {
        if condition {
            ifTransform(self)
        } else {
            elseTransform(self)
        }
    }
    
    // MARK: - Optional Value Conditional Transformation with Else Case
    /// Applies a transformation to a view if a non-optional value exists, otherwise applies an alternative transformation.
    ///
    /// - Example Usage:
    ///   ```swift
    ///   let role: String? = "Admin"
    ///   Text("Guest")
    ///       .ifLetElse(role, ifTransform: { text, role in text.text("Welcome, \(role)") }, elseTransform: { text in text.text("Welcome, Guest") })
    ///   ```
    @ViewBuilder
    func ifLetElse<T, TrueContent: View, FalseContent: View>(
        _ value: T?,
        ifTransform: (Self, T) -> TrueContent,
        elseTransform: (Self) -> FalseContent
    ) -> some View {
        if let unwrapped = value {
            ifTransform(self, unwrapped)
        } else {
            elseTransform(self)
        }
    }

    // MARK: - Optional Value & Boolean Conditional Modifier
    /// Applies a transformation to a view **only if both** a Boolean condition is `true` **and** an optional value exists.
    ///
    /// - Example Usage:
    ///   ```swift
    ///   let username: String? = "Sattam"
    ///   let isLoggedIn = true
    ///   Text("Guest")
    ///       .ifLetAnd(isLoggedIn, username) { text, name in
    ///           text.text("Welcome, \(name)").foregroundColor(.green)
    ///       }
    ///   ```
    @ViewBuilder
    func ifLetAnd<T, Content: View>(
        _ condition: Bool,
        _ value: T?,
        transform: (Self, T) -> Content
    ) -> some View {
        if condition, let unwrapped = value {
            transform(self, unwrapped)
        } else {
            self
        }
    }

    // MARK: - Optional Value & Boolean Conditional Transformation with Else Case
    /// Applies a transformation to a view **only if both** a Boolean condition is `true` **and** an optional value exists, otherwise applies an alternative transformation.
    ///
    /// - Example Usage:
    ///   ```swift
    ///   let role: String? = "Admin"
    ///   let isAuthorized = true
    ///   Text("Guest")
    ///       .ifLetAndElse(isAuthorized, role,
    ///           ifTransform: { text, role in text.text("Welcome, \(role)").foregroundColor(.blue) },
    ///           elseTransform: { text in text.text("Access Denied").foregroundColor(.red) }
    ///       )
    ///   ```
    @ViewBuilder
    func ifLetAndElse<T, TrueContent: View, FalseContent: View>(
        _ condition: Bool,
        _ value: T?,
        ifTransform: (Self, T) -> TrueContent,
        elseTransform: (Self) -> FalseContent
    ) -> some View {
        if condition, let unwrapped = value {
            ifTransform(self, unwrapped)
        } else {
            elseTransform(self)
        }
    }
}


