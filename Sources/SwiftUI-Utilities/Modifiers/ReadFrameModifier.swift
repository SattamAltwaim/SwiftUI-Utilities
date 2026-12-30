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
        onGeometryChange(for: CGRect.self) { proxy in
            proxy.frame(in: .global)
        } action: { frame in
            onFrameChange(frame)
        }
    }
}
