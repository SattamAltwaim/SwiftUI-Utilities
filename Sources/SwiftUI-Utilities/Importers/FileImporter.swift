//
//  FileImporter.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 30/01/2025.
//

import SwiftUI
import UniformTypeIdentifiers

// MARK: - File Importer Extension

@available(iOS 17.0, *)
extension View {
    
    /// Adds a file importer to the view, allowing the user to select a single file from the system.
    ///
    /// This modifier presents a system file picker when tapped, enabling file selection based on allowed content types.
    /// The selected file is returned through the completion handler.
    ///
    /// - Parameters:
    ///   - allowedContentTypes: An array of `UTType` specifying the types of files that can be selected (default is `.content`).
    ///   - buttonScale: A scaling factor for the button trigger (default is `0.75`).
    ///   - completion: A closure that returns the selected `LocalFile` or an error.
    ///
    /// - Example:
    ///   ```swift
    ///   struct ContentView: View {
    ///       var body: some View {
    ///           Color.clear
    ///               .fileImporter(allowedContentTypes: [.pdf, .image]) { result in
    ///                   switch result {
    ///                   case .success(let file): print("Selected file: \(file.name)")
    ///                   case .failure(let error): print("Error: \(error.localizedDescription)")
    ///                   }
    ///               }
    ///       }
    ///   }
    ///   ```
    ///
    /// - Returns: A modified `View` that supports single file selection.
    func fileImporter(allowedContentTypes: [UTType] = [.content], buttonScale: CGFloat = 0.75, _ completion: @escaping (Result<LocalFile, Error>) -> Void) -> some View {
        self.modifier(FileImporterModifier(allowedContentTypes: allowedContentTypes, buttonScale: buttonScale, completion: completion))
    }
    
    /// Adds a file importer to the view, allowing the user to select multiple files from the system.
    ///
    /// This modifier presents a system file picker when tapped, enabling selection of multiple files based on allowed content types.
    /// The selected files are returned through the completion handler.
    ///
    /// - Parameters:
    ///   - allowedContentTypes: An array of `UTType` specifying the types of files that can be selected (default is `.content`).
    ///   - buttonScale: A scaling factor for the button trigger (default is `0.75`).
    ///   - completion: A closure that returns an array of selected `LocalFile` objects or an error.
    ///
    /// - Example:
    ///   ```swift
    ///   struct ContentView: View {
    ///       var body: some View {
    ///           Color.clear
    ///               .fileImporter(allowedContentTypes: [.image, .text]) { result in
    ///                   switch result {
    ///                   case .success(let files): print("Selected files: \(files.count)")
    ///                   case .failure(let error): print("Error: \(error.localizedDescription)")
    ///                   }
    ///               }
    ///       }
    ///   }
    ///   ```
    ///
    /// - Returns: A modified `View` that supports multiple file selection.
    func fileImporter(allowedContentTypes: [UTType] = [.content], buttonScale: CGFloat = 0.75, _ completion: @escaping (Result<[LocalFile], Error>) -> Void) -> some View {
        self.modifier(MultiFileImporterModifier(allowedContentTypes: allowedContentTypes, buttonScale: buttonScale, completion: completion))
    }
}

// MARK: - Single File Importer Modifier

@available(iOS 17.0, *)
private struct FileImporterModifier: ViewModifier {
    let allowedContentTypes: [UTType]
    var buttonScale: CGFloat
    let completion: (Result<LocalFile, Error>) -> Void
    @State private var isPresented: Bool = false

    /// Modifies the view to add a button that triggers the file importer.
    func body(content: Content) -> some View {
        content
            .button(scale: buttonScale) {
                isPresented.toggle()
            }
            .fileImporter(isPresented: $isPresented, allowedContentTypes: allowedContentTypes) { result in
                switch result {
                case .success(let path):
                    completion(.success(LocalFile(localPath: path)))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }
}

// MARK: - Multiple File Importer Modifier

@available(iOS 17.0, *)
private struct MultiFileImporterModifier: ViewModifier {
    let allowedContentTypes: [UTType]
    var buttonScale: CGFloat
    let completion: (Result<[LocalFile], Error>) -> Void
    @State private var isPresented: Bool = false

    /// Modifies the view to add a button that triggers the multiple file importer.
    func body(content: Content) -> some View {
        content
            .button(scale: buttonScale) {
                isPresented.toggle()
            }
            .fileImporter(isPresented: $isPresented, allowedContentTypes: allowedContentTypes, allowsMultipleSelection: true) { result in
                switch result {
                case .success(let paths):
                    let importedFiles = paths.map { path in
                        return LocalFile(localPath: path)
                    }
                    completion(.success(importedFiles))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }
}
