//
//  CircularProgressView.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 27/08/2025.
//

import SwiftUI

// MARK: - Circular Progress Indicator View
/// A customizable circular progress indicator that displays progress as a filled arc around a circle.
///
/// This view provides a visual representation of progress using a circular design, with optional support
/// for displaying an SF Symbol icon in the center. The progress is shown as an arc that fills clockwise
/// as progress increases.
///
/// ### Use Cases:
/// 1. **Loading Indicators**:
///    - Examples: File downloads, API requests, or data processing.
///    - Provides clear visual feedback for time-consuming operations.
/// 2. **Progress Tracking**:
///    - Examples: Task completion, step-by-step workflows, or skill progression.
///    - Shows users how much of a process has been completed.
/// 3. **Dashboard Metrics**:
///    - Examples: Battery level, storage usage, or goal completion.
///    - Compact way to display percentage-based information.
///
/// ### Visual Choices:
/// 1. **Circular Design**:
///    - Uses a clean circular shape that's universally understood as a progress indicator.
///    - The arc fills clockwise from the top, following conventional progress direction.
/// 2. **Material Background**:
///    - Background uses `Material.regular` for subtle depth and consistency with system UI.
///    - Provides good contrast while maintaining visual hierarchy.
/// 3. **Scalable Design**:
///    - All elements scale proportionally based on the frame size.
///    - Maintains visual consistency across different sizes.
/// 4. **Optional Center Icon**:
///    - SF Symbol in the center provides context for what's being measured.
///    - Icon scales with the overall component size for consistency.
///
/// ### Example Usage:
/// ```swift
/// // Basic progress indicator
/// CircularProgressView(part: 75, whole: 100)
///
/// // With icon and custom size
/// CircularProgressView(part: 3, whole: 5, symbol: "star.fill", frame: 60)
///
/// // Download progress
/// CircularProgressView(part: downloadedBytes, whole: totalBytes, symbol: "arrow.down.circle")
/// ```
@available(iOS 13.0, *)
public struct CircularProgressView: View {
    // MARK: - Properties
    
    /// The current progress value (numerator of the progress fraction).
    var part: Double
    
    /// The total value representing 100% completion (denominator of the progress fraction).
    var whole: Double
    
    /// Optional SF Symbol to display in the center of the progress circle.
    /// Provides visual context for what progress is being measured.
    var symbol: String? = nil
    
    /// The diameter of the circular progress indicator in points.
    /// Default size of 44 follows Apple's recommended touch target size.
    var frame: CGFloat = 44
    
    // MARK: - Initializer
    /// Initializes a new `CircularProgressView` instance.
    /// - Parameters:
    ///   - part: The current progress value.
    ///   - whole: The total value representing 100% completion.
    ///   - symbol: An optional SF Symbol to display in the center of the progress circle (default is `nil`).
    ///   - frame: The diameter of the circular progress indicator (default is `44`).
    public init(part: Double, whole: Double, symbol: String? = nil, frame: CGFloat = 44) {
        self.part = part
        self.whole = whole
        self.symbol = symbol
        self.frame = frame
    }
    var fraction: Double {
        guard whole.isFinite, part.isFinite, whole > 0 else { return 0 }
        return min(max(part / whole, 0), 1)
    }

    // MARK: - Body
    /// Creates the visual layout of the circular progress indicator.
    ///
    /// The view uses a ZStack to layer the background circle, progress arc, and optional center icon.
    /// All elements scale proportionally based on the frame size.
    public var body: some View {
        // Calculate progress as a value between 0 and 1, then invert for trim operation
        let progress = 1 - fraction
        
        // Scale factor for maintaining proportional appearance across different sizes
        let multiplier = frame / 44
        
        ZStack { // Layered design with background, progress arc, and optional icon
            // Background circle providing the track for the progress arc
            Circle()
                .stroke(Material.regular, style: StrokeStyle(lineWidth: 5 * multiplier))
                // Uses material for subtle depth and system consistency
                .frame(width: frame, height: frame)
            
            // Progress arc that fills clockwise from the top
            Circle()
                .trim(from: progress, to: 1)
                // Trim creates the arc based on progress (inverted because trim works from start to end)
                .stroke(.primary, style: StrokeStyle(
                    lineWidth: 5 * multiplier,    // Stroke width scales with component size
                    lineCap: .round,              // Rounded ends for polished appearance
                    lineJoin: .round,             // Smooth joins at intersections
                    miterLimit: .infinity,        // No limit on sharp angle extensions
                    dash: [20, 0],                // Solid line (no dashing)
                    dashPhase: 0                  // No phase offset for dash pattern
                ))
                .rotationEffect(Angle(degrees: 90))
                // Rotate 90 degrees to start progress from the top instead of right
                .rotation3DEffect(Angle(degrees: 180), axis: (x: 1, y: 0, z: 0))
                // Flip horizontally so progress moves clockwise instead of counter-clockwise
                .frame(width: frame, height: frame)
            
            // Optional center icon for providing context
            if let symbol {
                Image(systemName: symbol) // SF Symbol icon
                    .foregroundStyle(.primary) // Matches system primary color
                    .font(.system(
                        size: fontSize(.body) * multiplier, // Font size scales with component
                        weight: .semibold,                  // Medium weight for good visibility
                        design: .rounded                    // Rounded design for modern feel
                    ))
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityValue(fraction.formatted(.percent))
    }
}
