//
//  TrackableScrollView.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 22/06/2024.
//

import SwiftUI

// MARK: - TrackableScrollView
/// A custom `ScrollView` implementation that tracks its scroll offset and notifies about changes.
///
/// `TrackableScrollView` provides additional functionality over the default `ScrollView`
/// by enabling scroll offset tracking and offering customizable margins and scroll indicator visibility.
///
/// - Generic Constraint:
///   - `Content`: The content to be displayed inside the scroll view, conforming to `View`.
///
/// - Key Features:
///   - Tracks vertical or horizontal scrolling offsets.
///   - Allows customization of content margins.
///   - Offers flexible content alignment.
///
/// Example Usage:
/// ```swift
///
/// func handleNewOffset(_ newOffset: CGFloat) {
///     print("Scroll offset: \(newOffset)")
/// }
///
/// TrackableScrollView(.vertical, onOffsetChange: handleNewOffset) {
///     VStack {
///         Text("Content goes here")
///     }
/// }
/// ```
@available(iOS 17.0, *)
public struct TrackableScrollView<Content>: View where Content: View {
    
    // MARK: - Properties
    
    /// The scrolling axes (`.vertical`, `.horizontal`, or both).
    let axes: Axis.Set
    
    /// A closure called whenever the scroll offset changes.
    /// - Parameter offset: The current offset of the scroll view.
    let onOffsetChange: (CGFloat) -> Void
    
    /// Margin at the top of the scrollable content.
    var topMargin: CGFloat
    
    /// Margin at the bottom of the scrollable content.
    var bottomMargin: CGFloat
    
    /// Margin at the leading edge of the scrollable content.
    var leadingMargin: CGFloat
    
    /// Margin at the trailing edge of the scrollable content.
    var trailingMargin: CGFloat
    
    /// The visibility of the scroll indicators.
    let scrollIndicators: ScrollIndicatorVisibility
    
    /// The content displayed inside the scroll view.
    let content: Content
    
    // MARK: - Initializer
    /// Initializes a new instance of `TrackableScrollView`.
    ///
    /// - Parameters:
    ///   - axes: The scrollable axis (`.vertical`, `.horizontal`, or both). Default is `.vertical`.
    ///   - onOffsetChange: Closure to handle offset changes during scrolling.
    ///   - scrollIndicators: The visibility of scroll indicators. Default is `.automatic`.
    ///   - topMargin: Top margin for the content. Default is `0`.
    ///   - bottomMargin: Bottom margin for the content. Default is `0`.
    ///   - leadingMargin: Leading margin for the content. Default is `0`.
    ///   - trailingMargin: Trailing margin for the content. Default is `0`.
    ///   - content: The content to be displayed inside the scroll view.
    public init(
        _ axes: Axis.Set = .vertical,
        onOffsetChange: @escaping (CGFloat) -> Void,
        scrollIndicators: ScrollIndicatorVisibility = .automatic,
        topMargin: CGFloat = 0,
        bottomMargin: CGFloat = 0,
        leadingMargin: CGFloat = 0,
        trailingMargin: CGFloat = 0,
        @ViewBuilder content: () -> Content
    ) {
        self.axes = axes
        self.onOffsetChange = onOffsetChange
        self.topMargin = topMargin
        self.bottomMargin = bottomMargin
        self.leadingMargin = leadingMargin
        self.trailingMargin = trailingMargin
        self.scrollIndicators = scrollIndicators
        self.content = content()
    }
    
    // MARK: - Body
    /// The body of the `TrackableScrollView`.
    ///
    /// This consists of a `ScrollView` wrapped in a `GeometryReader` for tracking
    /// scroll offset changes. The `onPreferenceChange` modifier observes the offset updates.
    public var body: some View {
        GeometryReader { outsideProxy in
            ScrollView(self.axes) {
                ZStack(alignment: self.axes == .vertical ? .top : .leading) {
                    // Invisible view to measure the scroll offset.
                    GeometryReader { insideProxy in
                        Color.clear
                            .preference(
                                key: ScrollOffsetPreferenceKey.self,
                                value: [
                                    self.calculateContentOffset(
                                        fromOutsideProxy: outsideProxy,
                                        insideProxy: insideProxy
                                    )
                                ]
                            )
                    }
                    VStack {
                        // Display the scrollable content.
                        self.content
                    }
                }
            }
            .contentMargins(.top, topMargin)    // Apply top margin.
            .contentMargins(.bottom, bottomMargin) // Apply bottom margin.
            .contentMargins(.leading, leadingMargin) // Apply leading margin.
            .contentMargins(.trailing, trailingMargin) // Apply trailing margin.
            .scrollIndicators(self.scrollIndicators) // Configure scroll indicator visibility.
            .scrollClipDisabled() // Disable scroll clipping for smoother scrolling.
            .onPreferenceChange(ScrollOffsetPreferenceKey.self) { value in
                // Update the offset using the provided closure on the main thread.
                Task { @MainActor in
                    self.onOffsetChange(value[0])
                }
            }
        }
    }
    
    // MARK: - Private Methods
    /// Calculates the content offset based on the outer and inner geometry proxies.
    ///
    /// - Parameters:
    ///   - outsideProxy: The geometry proxy representing the outer scroll view bounds.
    ///   - insideProxy: The geometry proxy representing the inner content bounds.
    /// - Returns: The calculated offset (vertical or horizontal).
    private func calculateContentOffset(
        fromOutsideProxy outsideProxy: GeometryProxy,
        insideProxy: GeometryProxy
    ) -> CGFloat {
        if axes == .vertical {
            // Calculate the vertical offset.
            return outsideProxy.frame(in: .global).minY - insideProxy.frame(in: .global).minY
        } else {
            // Calculate the horizontal offset.
            return outsideProxy.frame(in: .global).minX - insideProxy.frame(in: .global).minX
        }
    }
}

// MARK: - ScrollOffsetPreferenceKey
/// A preference key for passing scroll offset data up the view hierarchy.
///
/// This key enables the `TrackableScrollView` to communicate offset changes
/// through SwiftUI's preference system.
private struct ScrollOffsetPreferenceKey: PreferenceKey {
    /// The type of data stored by this key.
    typealias Value = [CGFloat]
    
    /// The default value (an array containing a single zero).
    static let defaultValue: Value = [0]
    
    /// Combines multiple values into a single array.
    ///
    /// - Parameters:
    ///   - value: The current value to modify.
    ///   - nextValue: A closure providing the next value to merge.
    static func reduce(value: inout Value, nextValue: () -> Value) {
        value.append(contentsOf: nextValue())
    }
}
