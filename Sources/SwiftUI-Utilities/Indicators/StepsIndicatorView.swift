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
        self.totalSteps = max(0, totalSteps)
        self.currentStep = min(max(0, currentStep), max(0, totalSteps))
    }

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var appeared = false

    public var body: some View {
        HStack {
            ForEach(0..<totalSteps, id: \.self) { index in
                Capsule()
                    .fill(Color.secondaryBackground)
                    .overlay {
                        Capsule()
                            .fill(.tint)
                            .scaleEffect(x: index < currentStep && (appeared || index + 1 < currentStep) ? 1 : 0,
                                         anchor: .leading)
                    }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: 5)
        .animation(reduceMotion ? nil : .linear(duration: 0.5), value: currentStep)
        .onAppear {
            withAnimation(reduceMotion ? nil : .linear(duration: 0.5)) { appeared = true }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityValue("\(currentStep) / \(totalSteps)")
    }
}
