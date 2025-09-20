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
    @Binding var trigger: Bool // Binding to control when the effect is triggered.
    let magnitude: CGFloat // The magnitude of the shaking effect.
    @State private var animatedTrigger = false // Internal state to control the animation.

    func body(content: Content) -> some View {
        content
            .offset(x: animatedTrigger ? magnitude : 0) // Apply horizontal offset for the shake effect.
            .onChange(of: trigger) { _, _ in
                // Observe changes to the `trigger` binding.
                withAnimation(.spring) {
                    // Trigger the shake animation using a spring animation.
                    animatedTrigger = true
                    
                    // Trigger haptic feedback for an error.
                    Haptic.instance.notification(type: .error)
                    
                    // Reset the animation and the trigger after a short delay.
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                        self.trigger = false
                        self.animatedTrigger = false
                    }
                }
            }
    }
}

// MARK: - Detailed Comments

/*
1. `errorEffect(_:magnitude:)`:
   - A public extension on `View` that makes it easy to add an error effect to any view.
   - It wraps the `ErrorEffectModifier` to simplify usage for developers.

2. `ErrorEffectModifier`:
   - A private `ViewModifier` that applies the error effect to a view.
   - The modifier listens for changes to a `trigger` binding and applies an animation and haptic feedback.

3. Parameters:
   - `trigger`: A `Binding<Bool>` that activates the effect when set to `true`.
   - `magnitude`: A `CGFloat` that defines the intensity of the shaking motion.

4. Animation Details:
   - The shake effect uses a horizontal offset (`offset(x:)`) with a spring animation for a smooth, natural feel.

5. Haptic Feedback:
   - The `Haptic.instance.notification(type: .error)` call triggers a vibration to indicate an error.

6. Reset Mechanism:
   - The `trigger` binding and the internal state `animatedTrigger` are reset after a short delay (0.1 seconds) to prepare for future triggers.

7. Example Usage:
   - The provided example demonstrates how to add the error effect to a button that simulates an error event.
*/
