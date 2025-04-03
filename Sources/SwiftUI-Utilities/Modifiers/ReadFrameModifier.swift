//
//  ReadFrameModifier.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 14/06/2024.
//

import SwiftUI

// MARK: - Public Extension for Reading Frame
@available(iOS 17.0, *)
public extension View {
    /// A modifier to read the global frame (`CGRect`) of a view and receive it via a closure.
    ///
    /// - Parameter onFrameChange: An escaping closure that passes the `CGRect` of the view
    ///                            in global coordinates whenever it changes.
    /// - Returns: A modified view that reports its global frame to the provided closure.
    ///
    /// ### Example Usage:
    /// ```swift
    /// struct ContentView: View {
    ///     var body: some View {
    ///         Text("Observe my frame")
    ///             .readFrame { rect in
    ///                 print("New global frame: \(rect)")
    ///             }
    ///     }
    /// }
    /// ```
    func readFrame(_ onFrameChange: @escaping (CGRect) -> Void) -> some View {
        // Applies the custom view modifier `ReadFrameModifier`
        return self.modifier(ReadFrameModifier(onFrameChange: onFrameChange))
    }
}

// MARK: - Private View Modifier for Reading Frame
@available(iOS 17.0, *)
private struct ReadFrameModifier: ViewModifier {
    /// Closure to receive the updated frame
    let onFrameChange: (CGRect) -> Void
    
    /// `body(content:)` applies the frame observer to the provided content
    func body(content: Content) -> some View {
        content
            .overlay {
                GeometryReader { proxy in
                    Color.clear // Invisible view that forces layout calculations
                        .onAppear {
                            // Capture the initial frame of the view when it appears
                            let frame = proxy.frame(in: .global)
                            onFrameChange(frame)
                        }
                        .onChange(of: proxy.frame(in: .global)) { oldFrame, newFrame in
                            // Prevent redundant updates by checking if the frame actually changed
                            guard newFrame != oldFrame else { return }
                            onFrameChange(newFrame)
                        }
                }
            }
    }
}
