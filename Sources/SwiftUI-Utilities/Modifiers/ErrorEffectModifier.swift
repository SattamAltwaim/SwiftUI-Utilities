//
//  ErrorEffectModifier.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 14/06/2024.
//

import Foundation
import SwiftUI

// MARK: - Public Extension for Error Effect

@available(iOS 17.0, macOS 14.0, *)
public extension View {
    /// Adds an "error effect" animation to the view.
    ///
    /// This modifier triggers a shaking effect (horizontal offset animation) when the provided binding becomes `true`.
    /// It also triggers a haptic feedback for an error notification.
    ///
    /// - Parameters:
    ///   - trigger: A `Binding` to a `Bool` that controls when the effect should activate.
    ///   - magnitude: The intensity of the shake effect, measured in points. Default is `64`.
    ///
    /// - Returns: A modified view that applies the error effect when triggered.
    ///
    /// ### Example Usage:
    /// ```swift
    /// struct ContentView: View {
    ///     @State private var showError: Bool = false
    ///
    ///     var body: some View {
    ///         Button("Trigger Error") {
    ///             showError = true
    ///         }
    ///         .errorEffect($showError, magnitude: 32)
    ///         .padding()
    ///     }
    /// }
    /// ```
    func errorEffect(_ trigger: Binding<Bool>, magnitude: CGFloat = 64) -> some View {
        return self.modifier(ErrorEffectModifier(trigger: trigger, magnitude: magnitude))
    }
}

// MARK: - Private View Modifier for Error Effect

@available(iOS 17.0, macOS 14.0, *)
private struct ErrorEffectModifier: ViewModifier {
    @Binding var trigger: Bool
    let magnitude: CGFloat
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var offset: CGFloat = 0

    func body(content: Content) -> some View {
        content
            .offset(x: offset)
            .sensoryFeedback(.error, trigger: trigger) { _, newValue in newValue }
            .task(id: trigger) {
                guard trigger else {
                    offset = 0
                    return
                }
                if !reduceMotion {
                    withAnimation(.easeOut(duration: 0.1)) { offset = magnitude }
                    try? await Task.sleep(for: .milliseconds(100))
                    guard !Task.isCancelled else { return }
                }
                withAnimation(reduceMotion ? nil : .spring) {
                    offset = 0
                    trigger = false
                }
            }
    }
}
