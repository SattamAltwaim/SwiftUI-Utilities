//
//  StepsIndicator.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 27/08/2025.
//

import SwiftUI

// MARK: - Steps Indicator View
/// A horizontal progress indicator that shows step-by-step completion using capsule shapes.
///
/// This view displays progress through a multi-step process using a series of capsule-shaped
/// indicators. Completed steps are filled with the tint color, the current step shows animated
/// progress, and future steps remain unfilled.
///
/// ### Use Cases:
/// 1. **Onboarding Flows**:
///    - Examples: User registration, app setup, or tutorial walkthrough.
///    - Shows users how many steps remain in the process.
/// 2. **Form Wizards**:
///    - Examples: Multi-page forms, checkout processes, or data collection.
///    - Provides clear visual feedback on form completion progress.
/// 3. **Task Workflows**:
///    - Examples: Project milestones, approval processes, or sequential tasks.
///    - Helps users understand their position in a linear workflow.
///
/// ### Visual Choices:
/// 1. **Capsule Shape**:
///    - Uses smooth, rounded capsules that feel modern and approachable.
///    - Horizontal layout naturally guides the eye from left to right.
/// 2. **Three-State Design**:
///    - Completed steps use the system tint color for clear success indication.
///    - Current step shows animated progress with a sliding fill effect.
///    - Future steps use secondary background color to show remaining work.
/// 3. **Animated Transitions**:
///    - Smooth linear animation when progressing between steps.
///    - 0.5-second duration provides satisfying feedback without being slow.
/// 4. **Adaptive Width**:
///    - Expands to fill available horizontal space automatically.
///    - Fixed height of 5 points keeps the indicator subtle but visible.
///
/// ### Example Usage:
/// ```swift
/// // Basic step indicator
/// StepsIndicatorView(totalSteps: 5, currentStep: 3)
///
/// // In an onboarding flow
/// StepsIndicatorView(totalSteps: onboardingSteps.count, currentStep: currentOnboardingStep)
///
/// // Form progress
/// StepsIndicatorView(totalSteps: formPages.count, currentStep: currentFormPage)
/// ```
@available(iOS 13.0, *)
public struct StepsIndicatorView: View {
    // MARK: - Properties
    
    /// The total number of steps in the process.
    /// Must be greater than 0 for the indicator to display properly.
    var totalSteps: Int
    
    /// The current step in the process (1-indexed).
    /// Should be between 1 and totalSteps inclusive.
    var currentStep: Int
    
    // MARK: - Initializer
    /// Initializes a new `StepsIndicatorView` instance.
    /// - Parameters:
    ///   - totalSteps: The total number of steps in the process.
    ///   - currentStep: The current step in the process (1-indexed)
    public init(totalSteps: Int, currentStep: Int) {
        self.totalSteps = totalSteps
        self.currentStep = currentStep
        self.animate = animate
        self.width = width
    }
    
    /// Controls the animation state for the current step's progress fill.
    /// Toggles between false and true to trigger the sliding animation.
    @State private var animate = false
    
    /// Stores the width of the current step capsule for the sliding animation.
    /// Updated by the frame reader to ensure the animation fills the exact width.
    @State private var width: CGFloat = 0
    
    // MARK: - Body
    /// Creates the visual layout of the steps indicator.
    ///
    /// Uses an HStack to arrange capsule indicators horizontally, with different
    /// styling based on each step's completion state.
    public var body: some View {
        HStack { // Horizontal arrangement of step indicators
            ForEach(0..<totalSteps, id: \.self) { step in
                if step < (currentStep - 1) {
                    // Completed steps: filled with tint color
                    Capsule()
                        .foregroundStyle(TintShapeStyle())
                        // Uses TintShapeStyle for automatic light/dark mode adaptation
                } else if step == (currentStep - 1) {
                    // Current step: animated progress with sliding fill
                    Capsule()
                        .foregroundStyle(Color.secondaryBackground)
                        // Background capsule uses secondary color for subtle appearance
                        .readFrame(updateWidth)
                        // Reads the frame to get exact width for animation
                        .onAppear(perform: {
                            withAnimation(.linear(duration: 0.5)) {
                                animate = true
                            }
                        })
                        // Triggers animation when this step becomes current
                        .overlay(alignment: .leading) {
                            Capsule()
                                .foregroundStyle(TintShapeStyle())
                                // Progress fill uses tint color to match completed steps
                                .frame(width: animate ? width : 0, alignment: .leading)
                                // Animates from 0 width to full width when animate is true
                        }
                } else {
                    // Future steps: unfilled background only
                    Capsule()
                        .foregroundStyle(Color.secondaryBackground)
                        // Uses secondary background to indicate incomplete state
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: 5)
        // Expands to fill available width while maintaining fixed height
        .onChange(of: currentStep) { _, _ in
            // Reset and restart animation when step changes
            animate = false
            withAnimation(.linear(duration: 0.5)) {
                animate = true
            }
        }
    }
    
    // MARK: - Helper Methods
    /// Updates the stored width value when the frame changes.
    ///
    /// This function is called by the frame reader to capture the exact width
    /// of the current step capsule, ensuring the animation fills the complete width.
    ///
    /// - Parameter frame: The CGRect containing the capsule's frame information.
    private func updateWidth(_ frame: CGRect) {
        DispatchQueue.main.async {
            width = frame.width // Store the width for use in the animation
        }
    }
}
