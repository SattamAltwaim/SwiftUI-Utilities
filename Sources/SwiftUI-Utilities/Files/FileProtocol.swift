//
//  FileProtocol.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 25/01/2025.
//

import Foundation

/// A protocol defining the essential properties and methods for handling file-related operations.
///
/// This protocol abstracts common file attributes and size retrieval,
/// allowing conforming types to represent various file formats while
/// ensuring efficient file management.
///
/// ### Example Usage:
/// ```swift
/// struct MyFile: FileProtocol {
///     var path: URL
///     var name: String { path.lastPathComponent }
///     var fileExtension: String { path.pathExtension }
///     var type: FileType { FileType(fileExtension: fileExtension) }
///
///     static var fileSizeCache: [URL: Int64] = [:]
///
///     func getSizeInBytes() async -> Int64? {
///         // Implementation here...
///     }
/// }
/// ```
@available(iOS 13.0.0, *)
protocol FileProtocol {
    
    // MARK: - File Properties
    
    /// The file's location in the file system.
    var path: URL { get }
    
    /// The file's name, including its extension.
    var name: String { get }
    
    /// The file's extension (e.g., "txt", "pdf", "jpg").
    var fileExtension: String { get }
    
    /// The file type, categorized based on its extension.
    var type: FileType { get }
    
    // MARK: - Caching Mechanism
    
    /// A shared dictionary cache for storing file sizes, reducing redundant disk reads.
    static var fileSizeCache: [URL: Int64] { get set }
    
    // MARK: - File Operations
    
    /// Asynchronously retrieves the file size in bytes.
    ///
    /// - Returns: The file size in bytes (`Int64`), or `nil` if retrieval fails.
    func getSizeInBytes() async -> Int64?
}


