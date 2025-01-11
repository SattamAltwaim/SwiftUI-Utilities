//
//  BindFrameModifier.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 14/06/2024.
//

import Foundation
import SwiftUI

// MARK: - Public Extension for Binding Frame Size

@available(iOS 17.0, *)
extension View {
    /// A modifier to bind the width and height of a view to external `@Binding` variables.
    ///
    /// This function attaches a `BindFrameModifier` to the view, allowing you to observe
    /// and react to changes in the view's frame size. The width and height of the view are
    /// continuously updated in the provided `Binding` variables.
    ///
    /// - Parameters:
    ///   - name: An optional debug name for the view. If provided, it prints the frame size to the console
    ///           whenever the view's size changes. Default is nil.
    ///   - width: A `Binding` to a `CGFloat` that holds the width of the view.
    ///   - height: A `Binding` to a `CGFloat` that holds the height of the view.
    ///
    /// - Returns: A modified view that updates the provided bindings with its frame size.
    ///
    /// ### Example Usage:
    /// ```swift
    /// struct ContentView: View {
    ///     @State private var width: CGFloat = 0
    ///     @State private var height: CGFloat = 0
    ///
    ///     var body: some View {
    ///         Text("Resizable View")
    ///             .bindFrame(width: $width, height: $height)
    ///             .padding()
    ///             .onChange(of: width) { newWidth in
    ///                 print("Width updated to \(newWidth)")
    ///             }
    ///             .onChange(of: height) { newHeight in
    ///                 print("Height updated to \(newHeight)")
    ///             }
    ///     }
    /// }
    /// ```
    func bindFrame(name: String? = nil, width: Binding<CGFloat>, height: Binding<CGFloat>) -> some View {
        return self.modifier(BindFrameModifier(name: name, width: width, height: height))
    }
}

// MARK: - Private View Modifier for Binding Frame Size

@available(iOS 17.0, *)
private struct BindFrameModifier: ViewModifier {
    let name: String? // Optional debug name for the view.
    @Binding var width: CGFloat // A binding to store the width of the view.
    @Binding var height: CGFloat // A binding to store the height of the view.

    func body(content: Content) -> some View {
        content
            .overlay {
                // The overlay is used to add a transparent layer with a `GeometryReader`.
                GeometryReader { proxy in
                    Color.clear // Transparent color ensures no visual changes to the view.
                        .onAppear {
                            // Triggered when the view appears on the screen.
                            height = proxy.frame(in: .global).height
                            width = proxy.frame(in: .global).width
                            if let name {
                                print("\(name) height is appeared as \(proxy.frame(in: .global).height)")
                                print("\(name) width is appeared as \(proxy.frame(in: .global).width)")
                            }
                        }
                        .onChange(of: proxy.frame(in: .global)) { _ in
                            // Triggered whenever the frame of the view changes.
                            height = proxy.frame(in: .global).height
                            width = proxy.frame(in: .global).width
                            if let name {
                                print("\(name) height is changed to \(proxy.frame(in: .global).height)")
                                print("\(name) width is changed to \(proxy.frame(in: .global).width)")
                            }
                        }
                }
            }
    }
}

// MARK: - Detailed Comments

/*
1. `bindFrame(name:width:height:)`:
   - A public extension on `View` that simplifies the usage of `BindFrameModifier`.
   - The `name` parameter is optional and is used for debugging. If provided, it prints frame dimensions to the console.

2. `BindFrameModifier`:
   - A private `ViewModifier` that uses a `GeometryReader` to measure the size of a view and update external bindings.
   - It uses an `overlay` to ensure the measurement does not affect the view's layout.
   - The `onAppear` and `onChange` modifiers are used to update the bindings whenever the view's frame changes.

3. `GeometryReader`:
   - A powerful tool in SwiftUI for measuring the dimensions of a view.
   - In this modifier, it measures the frame of the view in the global coordinate space (`proxy.frame(in: .global)`).

4. Debugging:
   - If the `name` parameter is provided, the modifier prints the dimensions of the view to the console when it appears or changes.

5. Example Usage:
   - The example demonstrates how to bind a view's dimensions to `@State` properties and observe changes.
*/
