//
//  Buttons.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 13/06/2024.
//

import SwiftUI

// MARK: - Custom Rounded Button
@available(iOS 16.0, *)
/// A custom button with a rounded rectangular shape that integrates seamlessly with Apple's UI design.
///
/// ### Use Cases:
/// 1. **Primary Call-to-Actions**:
///    - Examples: "Submit", "Sign Up", or "Proceed" buttons.
///    - Use when you want the button to be the most visually dominant element in the view.
/// 2. **Navigation and Forms**:
///    - Examples: "Next Step" or "Send Feedback".
///    - Rounded rectangular buttons are intuitive, touch-friendly, and visually consistent for these actions.
/// 3. **Prominent Yet Friendly Buttons**:
///    - Example: Prominent UI elements like "Get Started" or "Add to Cart".
///    - Their bold design and smooth edges invite interaction without feeling intrusive.
///
/// ### Visual Choices:
/// 1. **Smooth Radius**:
///    - Ensures consistency with other UI elements in iOS/macOS, which favor smooth-rounded rectangles over sharp or circular shapes.
///    - Rounded corners create a polished, approachable aesthetic that feels at home within the Apple ecosystem.
/// 2. **Adaptable Width**:
///    - The button automatically spans the available space, ensuring it integrates into flexible layouts.
///    - Provides a cohesive appearance across different screen sizes or orientations.
/// 3. **Loading State**:
///    - A spinner replaces the content when the button is busy, improving feedback and aligning with Apple's Human Interface Guidelines for responsiveness.
///
/// ### Example Usage:
/// ```swift
/// RoundedButton(.primary, title: "Next")
///     .button {
///         print("Next button tapped!")
///     }
/// ```
public struct RoundedButton: View {
    // MARK: - Properties

    /// Determines the button's style (e.g., primary, secondary, material).
    let type: ButtonType

    /// The text to display inside the button, localized for multi-language support.
    let title: LocalizedStringKey

    /// An optional SF Symbol to display alongside the title (e.g., an icon for "Add" or "Delete").
    let symbol: String?

    /// The font style for the button's text and symbol.
    let font: Font

    /// The height of the button, ensuring consistent vertical size.
    let height: CGFloat

    /// The corner radius of the button's shape.
    /// A smooth radius of 18 was chosen to align with Apple's modern design language.
    let radius: CGFloat

    /// Determines whether the button is enabled or visually muted when disabled.
    let isAvailable: Bool

    /// Indicates whether a loading spinner replaces the button content.
    let isLoading: Bool

    // MARK: - Initializer
    /// Initializes the `RoundedButton` with customizable parameters.
    public init(
        _ type: ButtonType,
        title: LocalizedStringKey,
        symbol: String? = nil, // Optional SF Symbol for visual clarity.
        font: Font = .headline, // Default font emphasizes the button's importance.
        height: CGFloat = 50, // A standard height ensures a touch-friendly design.
        radius: CGFloat = 18, // Smooth rounding ensures visual consistency with Apple UI elements.
        isAvailable: Bool = true, // Defaults to enabled for typical use.
        isLoading: Bool = false // Defaults to showing content rather than a spinner.
    ) {
        self.type = type
        self.title = title
        self.symbol = symbol
        self.font = font
        self.height = height
        self.radius = radius
        self.isAvailable = isAvailable
        self.isLoading = isLoading
    }

    // MARK: - Body
    /// Creates the visual layout of the button.
    ///
    /// The layout is flexible, responsive, and visually aligned with the rest of the UI.
    public var body: some View {
        HStack(spacing: 5) { // Horizontal stack for symbol and text.
            if !isLoading { // If not loading, display the button content.
                if let symbol { // If an SF Symbol is provided:
                    Image(systemName: symbol) // Display the icon.
                        .font(font) // Matches the text font size for consistency.
                        .fontWeight(.bold) // Makes the symbol visually prominent.
                        .foregroundStyle(type.foreground(isAvailable)) // Dynamically adjusts the color based on availability.
                }
                Text(title) // Displays the button's title.
                    .font(font) // Uses the specified font style.
                    .fontWeight(.bold) // Emphasizes the text for readability.
                    .foregroundStyle(type.foreground(isAvailable)) // Matches the text color to the button's state.
            } else { // If loading:
                ProgressView() // Show a spinner.
                    .progressViewStyle(.circular) // Ensures the spinner matches system conventions.
                    .tint(type.foreground(isAvailable)) // Tints the spinner with the button's foreground color.
                    .scaleEffect(1.1) // Slightly enlarges the spinner for visibility.
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(title))
        .accessibilityValue(isLoading ? Text("Loading") : Text(""))
        .frame(maxWidth: .infinity, maxHeight: height)
        // Ensures the button expands to fill available horizontal space and maintains its height.

        .background(type.background(isAvailable))
        // Dynamically applies the background style (e.g., filled for primary, translucent for material).

        .clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
        // Clips the button to a smooth, rounded rectangle.
        // Smooth corners align with Apple's native button design.
    }
}

// MARK: - Custom Capsule Button
@available(iOS 16.0, *)
/// A custom button with a capsule shape, ideal for secondary actions or options.
///
/// ### Use Cases:
/// 1. **Choices or Secondary Actions**:
///    - Examples: "Save", "Delete", or "Retry".
///    - Capsule buttons are less visually dominant than rounded buttons but still clear and actionable.
/// 2. **Compact Form Actions**:
///    - Examples: Inline buttons in forms or cards, where subtle yet distinct actions are needed.
///
/// ### Visual Choices:
/// 1. **Capsule Shape**:
///    - Chosen for its minimal, streamlined appearance.
///    - A capsule shape naturally draws attention to the text or icon inside while avoiding visual bulk.
/// 2. **Loading State**:
///    - Displays a spinner to provide feedback for long-running actions.
///    - Keeps the capsule's design intact while improving user experience.
/// 3. **Flexible Width**:
///    - Automatically expands to fill the available space, making it suitable for dynamic layouts.
///
/// ### Example Usage:
/// ```swift
/// CapsuleButton(.primary, title: "Save", symbol: "square.and.arrow.down.fill")
///     .button {
///         print("Save button tapped!")
///     }
/// CapsuleButton(.secondary, title: "Delete", symbol: "trash.fill")
///     .button(role: .destructive) {
///         print("Delete button tapped!")
///     }
/// ```
public struct CapsuleButton: View {
    // MARK: - Properties

    /// Determines the button's style (e.g., primary, secondary, material).
    let type: ButtonType

    /// The text to display inside the button, localized for multi-language support.
    let title: LocalizedStringKey

    /// An optional SF Symbol to display alongside the title (e.g., an icon for "Delete").
    let symbol: String?

    /// The font style for the button's text and symbol.
    let font: Font

    /// The height of the button, ensuring consistent vertical size.
    let height: CGFloat

    /// Determines whether the button is enabled or visually muted when disabled.
    let isAvailable: Bool

    /// Indicates whether a loading spinner replaces the button content.
    let isLoading: Bool

    // MARK: - Initializer
    /// Initializes the `CapsuleButton` with customizable parameters.
    public init(
        _ type: ButtonType,
        title: LocalizedStringKey,
        symbol: String? = nil, // Optional SF Symbol for visual clarity.
        font: Font = .headline, // Default font for clear readability.
        height: CGFloat = 50, // Standard height for usability and design consistency.
        isAvailable: Bool = true, // Defaults to enabled for typical use.
        isLoading: Bool = false // Defaults to showing content rather than a spinner.
    ) {
        self.type = type
        self.title = title
        self.symbol = symbol
        self.font = font
        self.height = height
        self.isAvailable = isAvailable
        self.isLoading = isLoading
    }

    // MARK: - Body
    /// Creates the visual layout of the capsule button.
    ///
    /// The design is compact, responsive, and visually subtle, making it ideal for inline or secondary actions.
    public var body: some View {
        HStack(spacing: 5) { // Horizontal layout for symbol and text.
            if !isLoading { // If not loading, display the button content.
                if let symbol { // If an SF Symbol is provided:
                    Image(systemName: symbol) // Display the icon.
                        .font(font) // Matches the text font size for consistency.
                        .fontWeight(.bold) // Makes the symbol visually prominent.
                        .foregroundStyle(type.foreground(isAvailable)) // Dynamically adjusts the color based on availability.
                }
                Text(title) // Displays the button's title.
                    .font(font) // Uses the specified font style.
                    .fontWeight(.bold) // Emphasizes the text for readability.
                    .foregroundStyle(type.foreground(isAvailable)) // Matches the text color to the button's state.
            } else { // If loading:
                ProgressView() // Show a spinner.
                    .progressViewStyle(.circular) // Ensures the spinner matches system conventions.
                    .tint(type.foreground(isAvailable)) // Tints the spinner with the button's foreground color.
                    .scaleEffect(1.1) // Slightly enlarges the spinner for visibility.
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(Text(title))
        .accessibilityValue(isLoading ? Text("Loading") : Text(""))
        .frame(maxWidth: .infinity, maxHeight: height)
        // Ensures the button expands to fill available horizontal space and maintains its height.

        .background(type.background(isAvailable))
        // Dynamically applies the background style (e.g., filled for primary, translucent for material).

        .clipShape(Capsule())
        // Clips the button into a capsule shape for a sleek, streamlined look.
    }
}

// MARK: - Custom Circular Button
@available(iOS 16.0, *)
/// A custom button with a circular shape, ideal for compact, icon-only actions.
///
/// ### Use Cases:
/// 1. **Navigation or Toolbar Buttons**:
///    - Examples: "Back", "Add", or "More Options".
///    - Circular buttons are commonly found in navigation bars or toolbars where space is limited.
/// 2. **Icon-Only Actions**:
///    - Examples: Floating "+" buttons or delete icons.
///    - Best suited for single-purpose actions that don't require text labels.
///
/// ### Visual Choices:
/// 1. **Circular Shape**:
///    - Keeps the design minimal while emphasizing the icon inside.
///    - Works well in tight spaces like navigation bars or toolbars.
/// 2. **Compact Size**:
///    - A frame size of 35 ensures the button remains small and unobtrusive.
///    - Large enough to maintain touch accuracy while fitting within compact layouts.
///
/// ### Example Usage:
/// ```swift
/// CircularButton(symbol: "plus")
///     .button {
///         print("Add button tapped!")
///     }
/// CircularButton(.material, symbol: "ellipsis")
///     .button {
///         print("More button tapped!")
///     }
/// ```
public struct CircularButton: View {
    // MARK: - Properties

    /// Determines the button's style (e.g., primary, secondary, material).
    let type: ButtonType

    /// The SF Symbol to display inside the button.
    let symbol: String

    /// Determines whether the button is enabled or visually muted when disabled.
    let isAvailable: Bool

    /// The font style for the symbol, controlling its size and weight.
    let font: Font

    /// The size of the button's frame, ensuring consistent width and height.
    let frame: CGFloat

    // MARK: - Initializer
    /// Initializes the `CircularButton` with customizable parameters.
    public init(
        _ type: ButtonType = .secondary,
        symbol: String, // SF Symbol for the button's icon.
        isAvailable: Bool = true, // Defaults to enabled for typical use.
        font: Font = Font.headline.weight(.heavy), // Default font ensures bold, clear icons.
        frame: CGFloat = 35 // Compact size for unobtrusive design.
    ) {
        self.type = type
        self.symbol = symbol
        self.isAvailable = isAvailable
        self.font = font
        self.frame = frame
    }

    // MARK: - Body
    /// Creates the visual layout of the circular button.
    ///
    /// The design is compact and minimal, focusing on the icon's visibility.
    public var body: some View {
        ZStack { // Overlapping layers for the background and symbol.
            Circle()
                .foregroundStyle(type.background(isAvailable))
            // Creates a circular background, styled dynamically based on the button's type and state.

            Image(systemName: symbol) // Displays the SF Symbol icon.
                .foregroundStyle(type.foreground(isAvailable)) // Matches the icon's color to the button's state.
                .font(font) // Applies the specified font size and weight to the icon.
        }
        .frame(width: frame, height: frame)
        // Ensures the button is a perfect circle by maintaining equal width and height.
    }
}
