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
    
    public var body: some View {
        let vertical = axes == .vertical
        Group {
            if #available(iOS 18, macOS 15, *) {
                ScrollView(axes) {
                    VStack { content }
                }
                .onScrollGeometryChange(for: CGFloat.self) { geometry in
                    vertical ? geometry.contentOffset.y : geometry.contentOffset.x
                } action: { _, offset in
                    onOffsetChange(offset)
                }
            } else {
                ScrollView(axes) {
                    VStack { content }
                        .onGeometryChange(for: CGFloat.self) { proxy in
                            let origin = proxy.frame(in: .scrollView).origin
                            return vertical ? -origin.y : -origin.x
                        } action: { offset in
                            onOffsetChange(offset)
                        }
                }
            }
        }
        .contentMargins(.top, topMargin)
        .contentMargins(.bottom, bottomMargin)
        .contentMargins(.leading, leadingMargin)
        .contentMargins(.trailing, trailingMargin)
        .scrollIndicators(scrollIndicators)
        .scrollClipDisabled()
    }
}
