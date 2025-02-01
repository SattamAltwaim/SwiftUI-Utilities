//
//  LocalFile.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 16/01/2025.
//

import Foundation
import UIKit
import QuickLookThumbnailing
import PDFKit

@available(iOS 16.0, *)
class LocalFile: @preconcurrency FileProtocol, Identifiable {
    // MARK: - Nested Validator
    private struct FilePathValidator {
        static private let invalidCharacters = CharacterSet(charactersIn: "<>:\"/\\|?*\n\r\t")
        private init() { }
        
        static func isValidFileName(_ name: String) -> Bool {
            !name.isEmpty && name.rangeOfCharacter(from: invalidCharacters) == nil
        }
        
        static func isValidFileExtension(_ ext: String) -> Bool {
            !ext.isEmpty && ext.rangeOfCharacter(from: invalidCharacters) == nil
        }
    }
    
    // MARK: - Public Properties
    let id: String
    var path: URL
    
    /// Caches for thumbnails & file sizes to avoid repeated calculations
    @MainActor internal static var thumbnailCache = [String: UIImage]()
    @MainActor internal static var fileSizeCache = [URL : Int64]()
    
    private(set) var thumbnail: UIImage?
    
    // MARK: - Computed Properties
    var name: String {
        return path.lastPathComponent
    }
    
    var fileExtension: String {
        return path.pathExtension
    }
    
    var type: FileType {
        return FileType(fileExtension: self.fileExtension)
    }
    
    private var isTemporaryFile: Bool {
        return path.path.hasPrefix(FileManager.default.temporaryDirectory.path)
    }
    
    // MARK: - Initializers
    
    /// Creates a LocalFile using an existing file `localPath`.
    init(id: String? = nil, localPath: URL) {
        self.id = id ?? UUID().uuidString
        self.path = localPath
    }
    
    /// Creates a LocalFile from an in-memory PDFDocument, writing it to temporary storage.
    init(id: String? = nil, pdf: PDFDocument, named fileName: String, allowOverwrite: Bool = false) throws {
        self.id = id ?? UUID().uuidString
        
        guard FilePathValidator.isValidFileName(fileName) else {
            throw NSError(domain: "LocalFile", code: 0, userInfo: [NSLocalizedDescriptionKey : "Invalid file name"])
        }
        
        let tempDirectory = FileManager.default.temporaryDirectory
        let tempPath = tempDirectory.appendingPathComponent(fileName).appendingPathExtension("pdf")
        
        if allowOverwrite {
            // Write PDF directly, overwriting existing file if present
            guard pdf.write(to: tempPath) else {
                throw NSError(domain: "LocalFile", code: 2, userInfo: [NSLocalizedDescriptionKey : "Failed to write PDF to temporary directory: \(tempPath)"])
            }
            self.path = tempPath
        } else {
            // Generate unique filename if conflict arises
            let uniqueTempPath = LocalFile.generateUniqueFilePath(for: tempPath)
            guard pdf.write(to: uniqueTempPath) else {
                throw NSError(domain: "LocalFile", code: 2, userInfo: [NSLocalizedDescriptionKey : "Failed to write PDF to unique temporary directory: \(uniqueTempPath)"])
            }
            self.path = uniqueTempPath
        }
    }
    
    /// Creates a LocalFile from raw `Data` by writing it to temporary storage.
    init(id: String? = nil, data: Data, name fileName: String, fileExtension: String? = nil, allowOverwrite: Bool = false) throws {
        self.id = id ?? UUID().uuidString
        
        guard FilePathValidator.isValidFileName(fileName) else {
            throw NSError(domain: "LocalFile", code: 0, userInfo: [NSLocalizedDescriptionKey : "Invalid file name"])
        }
        
        let pathExtension: String
        if let fileExtension {
            guard FilePathValidator.isValidFileExtension(fileExtension) else {
                throw NSError(domain: "LocalFile", code: 1, userInfo: [NSLocalizedDescriptionKey : "Invalid file extension"])
            }
            pathExtension = fileExtension
        } else {
            pathExtension = "dat"
        }
        
        let tempDirectory = FileManager.default.temporaryDirectory
        let tempPath = tempDirectory.appendingPathComponent(fileName).appendingPathExtension(pathExtension)
        
        // Write data to disk
        if allowOverwrite {
            try data.write(to: tempPath)
            self.path = tempPath
        } else {
            let uniqueTempPath = LocalFile.generateUniqueFilePath(for: tempPath)
            try data.write(to: uniqueTempPath, options: .withoutOverwriting)
            self.path = uniqueTempPath
        }
    }
    
    // MARK: - File Operations
    
    /// Copies the file from its current `path` to a specified `destination`.
    ///
    /// - Parameters:
    ///   - destination: Destination `URL` where the file should be copied.
    ///   - allowOverwrite: If `true`, an existing file at the destination will be overwritten.
    ///
    /// - Throws: An error if file copy fails or if the destination file already exists and overwrite is not allowed.
    func copy(to destination: URL, allowOverwrite: Bool) throws {
        let fileManager = FileManager.default
        
        // If the file is in a security-scoped location, begin access
        let didStartAccessing = self.accessSecurityResource()
        defer {
            if didStartAccessing {
                self.stopAccessingSecurityResource()
            }
        }
        
        // Check existence and handle overwrite logic
        if fileManager.fileExists(atPath: destination.path) {
            if allowOverwrite {
                // Attempt removing file at destination before copying
                try fileManager.removeItem(at: destination)
            } else {
                throw NSError(domain: "LocalFile", code: 4, userInfo: [
                    NSLocalizedDescriptionKey: "File already exists at destination and overwriting is not allowed."
                ])
            }
        }
        
        // Perform the actual copy
        try fileManager.copyItem(at: self.path, to: destination)
    }
    
    /// Moves the file from its current `path` to a specified `destination`, and updates the `path` property accordingly.
    ///
    /// - Parameters:
    ///   - destination: Destination `URL` where the file should be relocated (moved).
    ///   - allowOverwrite: If `true`, an existing file at the destination will be overwritten.
    ///
    /// - Throws: An error if file move fails or if the destination file already exists and overwrite is not allowed.
    func relocate(to destination: URL, allowOverwrite: Bool) throws {
        let fileManager = FileManager.default
        
        // If the file is in a security-scoped location, begin access
        let didStartAccessing = self.accessSecurityResource()
        defer {
            if didStartAccessing {
                self.stopAccessingSecurityResource()
            }
        }
        
        // Check existence and handle overwrite logic
        if fileManager.fileExists(atPath: destination.path) {
            if allowOverwrite {
                // Attempt removing file at destination before moving
                try fileManager.removeItem(at: destination)
            } else {
                throw NSError(domain: "LocalFile", code: 4, userInfo: [
                    NSLocalizedDescriptionKey: "File already exists at destination and overwriting is not allowed."
                ])
            }
        }
        
        // Perform the move
        try fileManager.moveItem(at: self.path, to: destination)
        
        // Update path to reflect new location
        self.path = destination
    }
    
    /// Removes the file from the filesystem.
    ///
    /// - Throws: Any error encountered when removing the file from disk.
    func remove() throws {
        // If the file is in a security-scoped location, begin access
        let didStartAccessing = self.accessSecurityResource()
        defer {
            if didStartAccessing {
                self.stopAccessingSecurityResource()
            }
        }
        
        // Perform the removal
        try FileManager.default.removeItem(at: self.path)
    }
    
    // MARK: - File Metadata Helpers
    
    /// Returns the file size in bytes. Uses a cache to reduce repeated filesystem lookups.
    @MainActor func getSizeInBytes() -> Int64? {
        // Return from cache if available
        if let cachedSize = LocalFile.fileSizeCache[path] {
            return cachedSize
        }
        
        do {
            let attributes = try FileManager.default.attributesOfItem(atPath: path.path())
            let fileSize = attributes[.size] as? Int64
            LocalFile.fileSizeCache[path] = fileSize
            return fileSize
        } catch {
            print("Error retrieving file size for \(path): \(error.localizedDescription)")
            return nil
        }
    }
    
    /// Generates a thumbnail asynchronously using `QLThumbnailGenerator`.
    ///
    /// - Parameters:
    ///   - preferredSize: Optionally specify a size; otherwise uses the default for this file type.
    ///   - completion: Called on the main thread with the resulting thumbnail or an error.
    @MainActor func generateThumbnail(size preferredSize: CGSize? = nil, _ completion: @escaping (UIImage?, Error?) -> Void) {
        let size = preferredSize ?? self.type.thumbnailSize(scale: 100)
        let cacheKey = "\(self.path.absoluteString)(\(size.width),\(size.height))"
        
        // Check thumbnail cache first
        if let cachedThumbnail = LocalFile.thumbnailCache[cacheKey] {
            self.thumbnail = cachedThumbnail
            completion(cachedThumbnail, nil)
            return
        }
        
        // If file is not in a temporary location, ensure security-scoped access
        if !isTemporaryFile {
            guard self.accessSecurityResource() else {
                let error = NSError(domain: "LocalFile", code: 3, userInfo: [NSLocalizedDescriptionKey : "Could not access file resource."])
                completion(nil, error)
                return
            }
        }
        
        // Generate thumbnail
        let scale = UIScreen.main.scale
        let request = QLThumbnailGenerator.Request(fileAt: self.path, size: size, scale: scale, representationTypes: .thumbnail)
        let generator = QLThumbnailGenerator.shared
        
        generator.generateBestRepresentation(for: request) { (thumbnail, error) in
            self.stopAccessingSecurityResource()
            
            if let thumbnailImage = thumbnail?.uiImage {
                self.thumbnail = thumbnailImage
                LocalFile.thumbnailCache[cacheKey] = thumbnailImage
            }
            completion(thumbnail?.uiImage, error)
        }
    }
    
    // MARK: - Unique File Naming
    /// Generates a unique file path if the original path already exists.
    static func generateUniqueFilePath(for originalPath: URL) -> URL {
        let fileManager = FileManager.default
        
        let directory = originalPath.deletingLastPathComponent()
        let fileName = originalPath.deletingPathExtension().lastPathComponent
        let fileExtension = originalPath.pathExtension
        
        var uniquePath = originalPath
        var counter = 1
        
        // Keep incrementing the counter until a unique file name is found
        while fileManager.fileExists(atPath: uniquePath.path) {
            uniquePath = directory.appendingPathComponent("\(fileName)(\(counter))").appendingPathExtension(fileExtension)
            counter += 1
        }
        
        return uniquePath
    }
    
    // MARK: - Deinitializer
    /// Cleans up the file if it was in a temporary directory.
    deinit {
        if isTemporaryFile {
            do {
                try FileManager.default.removeItem(at: path)
                print("Temporary file at \(path) was deleted.")
            } catch {
                print("Failed to delete temporary file at \(path): \(error.localizedDescription)")
            }
        }
    }
    
    // MARK: - Private Security Scoped Functions
    
    /// Begins accessing a security-scoped resource, if applicable.
    /// - Returns: `true` if access began successfully, otherwise `false`.
    private func accessSecurityResource() -> Bool {
        return self.path.startAccessingSecurityScopedResource()
    }
    
    /// Stops accessing a security-scoped resource.
    private func stopAccessingSecurityResource() {
        self.path.stopAccessingSecurityScopedResource()
    }
}
