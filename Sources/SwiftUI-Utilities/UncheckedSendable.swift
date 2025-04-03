//
//  UncheckedSendable.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 30/01/2025.
//

/// A generic wrapper that allows any type `T` to be treated as `Sendable` without compiler verification.
///
/// - **Warning:** This bypasses Swift's concurrency safety checks, meaning the responsibility of ensuring thread safety falls on the developer.
/// - **Usage:** Use this wrapper only when you're confident that the contained type `T` is either inherently safe for concurrent use
///   or will only be accessed in a way that avoids race conditions.
/// - **Example:**
///   ```swift
///   let safeValue = UncheckedSendable(value: someNonSendableObject)
///   ```
///
/// - **Why?**
///   Swift's concurrency model enforces thread safety by requiring certain types to conform to `Sendable`.
///   However, some types (like SwiftUI views) are not `Sendable`, even if they are used in a way that is safe.
///   `@unchecked Sendable` allows these types to be used in `@Sendable` closures, such as those required by `PhotosPicker`.
///
/// - **Risks:**
///   - If `T` is a reference type (e.g., a class), using this wrapper does not make it thread-safe.
///   - If `T` contains mutable state, it can lead to race conditions when accessed across multiple concurrency domains.
///   - Use with caution when working with actor-isolated properties or global shared state.
///
public struct UncheckedSendable<T>: @unchecked Sendable {
    /// The wrapped value of type `T`. This is now treated as `Sendable`, but the compiler does not enforce its safety.
    public var value: T
}
