//
//  NavigationButton.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 06/01/2025.
//

import SwiftUI

// MARK: - NavigationButton Enum for Common Symbols
/// An enum representing common navigation actions with associated SF Symbols.
///
/// This enum simplifies the process of using navigation-related symbols in SwiftUI apps,
/// providing a consistent and centralized way to access commonly used icons.
///
/// ### Visual Decisions:
/// 1. **Standardized Symbols**:
///    - Ensures all navigation buttons use SF Symbols, adhering to iOS design guidelines.
///    - Guarantees compatibility with dynamic font sizes and accessibility settings.
/// 2. **Action-Oriented Cases**:
///    - Each case represents a clear navigation action, ensuring intuitive use.
/// 3. **Compact Design**:
///    - Reduces redundancy by centralizing symbol logic, making the code easier to maintain.
///
/// Example Usage:
/// ```swift
/// let backSymbol = NavigationButton.back.symbol // Returns "chevron.backward"
/// let closeSymbol = NavigationButton.close.symbol // Returns "xmark"
/// ```
@available(iOS 13.0, *)
public enum NavigationButton {
    case close  // Represents a "close" or "dismiss" action.
    case next   // Represents a "next" or forward navigation action.
    case back   // Represents a "back" or reverse navigation action.
    case down   // Represents a "downward" navigation, often used for collapsing.
    case up     // Represents an "upward" navigation, often used for expanding.

    // MARK: - Symbol Association
    /// Returns the SF Symbol name associated with each navigation button type.
    ///
    /// ### Visual Decisions:
    /// - **Close (`xmark`)**:
    ///   - A simple and universally recognized symbol for closing or dismissing.
    ///   - Used across iOS for modals, alerts, and more.
    /// - **Next (`chevron.forward`)**:
    ///   - Indicates forward navigation, aligning with the natural reading direction in LTR languages.
    /// - **Back (`chevron.backward`)**:
    ///   - Indicates backward navigation, maintaining consistency with Apple's navigation patterns.
    /// - **Down (`chevron.compact.down`)**:
    ///   - Represents a downward collapse, commonly used for dropdowns or closing overlays.
    /// - **Up (`chevron.compact.up`)**:
    ///   - Represents an upward expansion, often used for revealing hidden content.
    ///
    /// These symbols were chosen for their clarity and alignment with Apple's Human Interface Guidelines.
    public var symbol: String {
        switch self {
        case .close:
            return "xmark"
        case .next:
            return "chevron.forward"
        case .back:
            return "chevron.backward"
        case .down:
            return "chevron.compact.down"
        case .up:
            return "chevron.compact.up"
        }
    }
}
