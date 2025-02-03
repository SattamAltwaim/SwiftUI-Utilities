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
    
    /// Adds a file importer to the view, allowing the user to select a single file.
    ///
    /// This version allows external control over the file picker's presentation using a binding to `isPresented`.
    /// The selected file is returned through the completion handler.
    ///
    /// - Parameters:
    ///   - isPresented: A binding controlling the visibility of the file importer.
    ///   - allowedContentTypes: An array of `UTType` specifying the allowed file types (default is `.content`).
    ///   - completion: A closure that returns the selected `LocalFile` or an error.
    ///
    /// - Example:
    ///   ```swift
    ///   struct ContentView: View {
    ///       @State private var isImporterPresented = false
    ///
    ///       var body: some View {
    ///           Button("Import File") {
    ///               isImporterPresented = true
    ///           }
    ///           .fileImporter(isPresented: $isImporterPresented, allowedContentTypes: [.pdf, .image]) { result in
    ///               switch result {
    ///               case .success(let file): print("Selected file: \(file.name)")
    ///               case .failure(let error): print("Error: \(error.localizedDescription)")
    ///               }
    ///           }
    ///       }
    ///   }
    ///   ```
    ///
    /// - Returns: A modified `View` that supports externally controlled single file selection.
    func fileImporter(isPresented: Binding<Bool>, allowedContentTypes: [UTType] = [.content], _ completion: @escaping (Result<LocalFile, Error>) -> Void) -> some View {
        self.modifier(FileImporterModifier(isPresented: isPresented, allowedContentTypes: allowedContentTypes, completion: completion))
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
    
    /// Adds a file importer to the view, allowing the user to select multiple files.
    ///
    /// This version allows external control over the file picker's presentation using a binding to `isPresented`.
    /// The selected files are returned through the completion handler.
    ///
    /// - Parameters:
    ///   - isPresented: A binding controlling the visibility of the file importer.
    ///   - allowedContentTypes: An array of `UTType` specifying the allowed file types (default is `.content`).
    ///   - completion: A closure that returns an array of selected `LocalFile` objects or an error.
    ///
    /// - Example:
    ///   ```swift
    ///   struct ContentView: View {
    ///       @State private var isImporterPresented = false
    ///
    ///       var body: some View {
    ///           Button("Import Files") {
    ///               isImporterPresented = true
    ///           }
    ///           .fileImporter(isPresented: $isImporterPresented, allowedContentTypes: [.image, .text]) { result in
    ///               switch result {
    ///               case .success(let files): print("Selected files: \(files.count)")
    ///               case .failure(let error): print("Error: \(error.localizedDescription)")
    ///               }
    ///           }
    ///       }
    ///   }
    ///   ```
    ///
    /// - Returns: A modified `View` that supports externally controlled multiple file selection.
    func fileImporter(isPresented: Binding<Bool>, allowedContentTypes: [UTType] = [.content], _ completion: @escaping (Result<[LocalFile], Error>) -> Void) -> some View {
        self.modifier(MultiFileImporterModifier(isPresented: isPresented, allowedContentTypes: allowedContentTypes, completion: completion))
    }
}

// MARK: - Single File Importer Modifier

@available(iOS 17.0, *)
private struct FileImporterModifier: ViewModifier {
    enum Mode {
        case automatic
        case programmable
    }
    let mode: Mode
    var isPresented: Binding<Bool>?
    let allowedContentTypes: [UTType]
    var buttonScale: CGFloat?
    let completion: (Result<LocalFile, Error>) -> Void
    
    init(isPresented: Binding<Bool>, allowedContentTypes: [UTType], completion: @escaping (Result<LocalFile, Error>) -> Void) {
        self.mode = .programmable
        self.isPresented = isPresented
        self.allowedContentTypes = allowedContentTypes
        self.buttonScale = nil
        self.completion = completion
    }
    
    init(allowedContentTypes: [UTType], buttonScale: CGFloat, completion: @escaping (Result<LocalFile, Error>) -> Void) {
        self.mode = .automatic
        self.isPresented = nil
        self.allowedContentTypes = allowedContentTypes
        self.buttonScale = buttonScale
        self.completion = completion
    }
    
    @State private var internalIsPresented: Bool = false
    
    private var isActive: Binding<Bool> {
        return self.isPresented ?? Binding(get: { internalIsPresented }, set: { internalIsPresented = $0})
    }
    
    /// Modifies the view to add a button that triggers the file importer.
    func body(content: Content) -> some View {
        content
            .ifLetAnd(mode == .automatic, buttonScale, transform: { content, scale in
                content.button(scale: scale, { internalIsPresented.toggle() })
            })
            .fileImporter(isPresented: isActive, allowedContentTypes: allowedContentTypes) { result in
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
    enum Mode {
        case automatic
        case programmable
    }
    let mode: Mode
    var isPresented: Binding<Bool>?
    let allowedContentTypes: [UTType]
    var buttonScale: CGFloat?
    let completion: (Result<[LocalFile], Error>) -> Void
    
    init(isPresented: Binding<Bool>, allowedContentTypes: [UTType], completion: @escaping (Result<[LocalFile], Error>) -> Void) {
        self.mode = .programmable
        self.isPresented = isPresented
        self.allowedContentTypes = allowedContentTypes
        self.buttonScale = nil
        self.completion = completion
    }
    
    init(allowedContentTypes: [UTType], buttonScale: CGFloat, completion: @escaping (Result<[LocalFile], Error>) -> Void) {
        self.mode = .automatic
        self.isPresented = nil
        self.allowedContentTypes = allowedContentTypes
        self.buttonScale = buttonScale
        self.completion = completion
    }
    
    @State private var internalIsPresented: Bool = false
    
    private var isActive: Binding<Bool> {
        return self.isPresented ?? Binding(get: { internalIsPresented }, set: { internalIsPresented = $0})
    }

    /// Modifies the view to add a button that triggers the multiple file importer.
    func body(content: Content) -> some View {
        content
            .ifLetAnd(mode == .automatic, buttonScale, transform: { content, scale in
                content.button(scale: scale, { internalIsPresented.toggle() })
            })
            .fileImporter(isPresented: isActive, allowedContentTypes: allowedContentTypes, allowsMultipleSelection: true) { result in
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
