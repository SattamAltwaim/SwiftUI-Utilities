//
//  FileType.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 24/01/2025.
//

import SwiftUI

// MARK: - FileType Enum
/// A SwiftUI enum for classifying and handling different file types based on file extensions.
///
/// This enum provides:
/// - Categorization of common file formats.
/// - Metadata such as associated SF Symbols for UI representation.
/// - Thumbnail aspect ratios for better UI layout consistency.
enum FileType: String, Codable {
    
    // MARK: - File Type Categories
    
    case image
    case video
    case audio
    case pdf
    case presentation
    case spreadsheet
    case document
    case text
    case sourceCode = "source_code"
    case executable
    case zip
    case disk
    case undefined
    
    // MARK: - Initialization
    
    /// Initializes a `FileType` based on the given file extension.
    ///
    /// - Parameter fileExtension: A string representing the file extension (e.g., "jpg", "mp4").
    /// - Note: This function is case-insensitive.
    init(fileExtension: String) {
        let ext = fileExtension.lowercased()
        
        switch ext {
        case "jpg", "jpeg", "png", "gif", "bmp", "tiff", "svg", "heic", "webp":
            self = .image
        case "mp4", "mkv", "mov", "avi", "flv", "wmv", "webm", "3gp":
            self = .video
        case "mp3", "wav", "flac", "aac", "ogg", "wma", "m4a", "amr":
            self = .audio
        case "pdf":
            self = .pdf
        case "ppt", "pptx", "key", "odp":
            self = .presentation
        case "xls", "xlsx", "ods", "csv", "tsv":
            self = .spreadsheet
        case "doc", "docx", "odt", "rtf", "pages":
            self = .document
        case "txt", "log", "md", "ini", "cfg", "json", "xml", "yaml", "yml":
            self = .text
        case "swift", "java", "py", "c", "h", "cpp", "js", "ts", "html", "css", "php", "rb", "go", "kt", "sql", "cs":
            self = .sourceCode
        case "exe", "msi", "bat", "sh", "apk", "app", "command", "bin", "jar", "elf", "run":
            self = .executable
        case "zip", "rar", "7z", "tar", "gz", "bz2", "xz":
            self = .zip
        case "iso", "dmg", "vhd", "vmdk", "img", "cue", "nrg", "qcow2":
            self = .disk
        default:
            self = .undefined
        }
    }
    
    // MARK: - SF Symbol Representation
    
    /// Returns an associated SF Symbol string representing the file type.
    ///
    /// These symbols help maintain a visually consistent UI representation in SwiftUI apps.
    var symbol: String {
        switch self {
        case .image:
            return "photo" // Represents image files
        case .video:
            return "film" // Represents video files
        case .audio:
            return "waveform" // Represents audio files
        case .pdf:
            return "doc.richtext" // Represents PDF documents
        case .presentation:
            return "sparkles.rectangle.stack" // Represents presentations
        case .spreadsheet:
            return "tablecells" // Represents spreadsheets
        case .document:
            return "append.page" // Represents general documents
        case .text:
            return "text.document" // Represents plain text files
        case .sourceCode:
            return "chevron.left.slash.chevron.right" // Represents source code files
        case .executable:
            return "apple.terminal" // Represents executable files
        case .zip:
            return "zipper.page" // Represents compressed files
        case .disk:
            return "opticaldisc" // Represents disk image files
        case .undefined:
            return "document" // Represents unknown file types
        }
    }
    
    // MARK: - Thumbnail Sizing
    
    /// Defines the aspect ratio for generating thumbnails based on file type.
    ///
    /// ### **Visual Decisions:**
    /// - **Videos & Presentations:** Typically widescreen (16:9), so **1.8:1** is used.
    /// - **Documents, PDFs, Spreadsheets, and Text Files:** Taller than wide, so **1:1.4** is used.
    /// - **Other File Types:** Square **1:1** aspect ratio for uniformity.
    private var thumbnailAspectRatio: (width: CGFloat, height: CGFloat) {
        switch self {
        case .video, .presentation:
            return (width: 1.8, height: 1) // Wide thumbnails for video content
        case .pdf, .spreadsheet, .document, .text, .sourceCode:
            return (width: 1, height: 1.4) // Taller thumbnails for documents
        default:
            return (width: 1, height: 1) // Default square aspect ratio
        }
    }
    
    /// Computes the size of a thumbnail based on a given scale factor.
    ///
    /// - Parameter scale: The scaling factor for thumbnail size.
    /// - Returns: A `CGSize` representing the thumbnail's dimensions.
    func thumbnailSize(scale: CGFloat) -> CGSize {
        return CGSize(
            width: thumbnailAspectRatio.width * scale,
            height: thumbnailAspectRatio.height * scale
        )
    }
}
