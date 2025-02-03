//
//  MediaImporter.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 18/01/2025.
//

import SwiftUI
import PhotosUI

// MARK: - Media File Alias
/// Defines `MediaFile` as an alias for `LocalFile`.
@available(iOS 16.0, *)
typealias MediaFile = LocalFile

// MARK: - Media Importer Extension
@available(iOS 17.0, *)
extension View {
    
    /// Adds a media importer to the view, allowing the user to select a single media file from the photo library.
    ///
    /// This modifier presents a `PhotosPicker` when tapped, enabling file selection based on an optional filter.
    /// The selected media file is returned through the completion handler.
    ///
    /// - Parameters:
    ///   - filter: A `PHPickerFilter` to specify allowed media types (e.g., images, videos).
    ///   - buttonScale: A scaling factor for the button trigger (default is `0.75`).
    ///   - completion: A closure returning the selected `MediaFile` or an error.
    ///
    /// - Example:
    ///   ```swift
    ///   struct ContentView: View {
    ///       var body: some View {
    ///           Color.clear
    ///               .mediaImporter(filter: .images) { result in
    ///                   switch result {
    ///                   case .success(let file): print("Selected media: \(file.name)")
    ///                   case .failure(let error): print("Error: \(error.localizedDescription)")
    ///                   }
    ///               }
    ///       }
    ///   }
    ///   ```
    ///
    /// - Returns: A modified `View` that supports single media selection.
    func mediaImporter(filter: PHPickerFilter? = nil, buttonScale: CGFloat = 0.75, _ completion: @escaping (Result<MediaFile, Error>) -> Void) -> some View {
        return self.modifier(MediaImporterModifier(filter: filter, buttonScale: buttonScale, completion: completion))
    }
    
    /// Adds an media importer to the view, allowing the user to select a single media file from the photo library.
    ///
    /// This version allows external control over the `PhotosPicker` presentation using a binding to `isPresented`.
    /// The selected media file is returned through the completion handler.
    ///
    /// - Parameters:
    ///   - isPresented: A binding controlling the visibility of the photos picker.
    ///   - filter: A `PHPickerFilter` to specify allowed media types (e.g., images, videos).
    ///   - completion: A closure returning the selected `MediaFile` or an error.
    ///
    /// - Example:
    ///   ```swift
    ///   struct ContentView: View {
    ///       @State var showMediaImporter = false
    ///       var body: some View {
    ///           Color.clear
    ///               .mediaImporter(isPresented: $showMediaImporter) { result in
    ///                   switch result {
    ///                   case .success(let file): print("Selected media: \(file.name)")
    ///                   case .failure(let error): print("Error: \(error.localizedDescription)")
    ///                   }
    ///               }
    ///       }
    ///   }
    ///   ```
    ///
    /// - Returns: A modified `View` that supports externally controlled single media selection.
    func mediaImporter(isPresented: Binding<Bool>, filter: PHPickerFilter? = nil, _ completion: @escaping (Result<MediaFile, Error>) -> Void) -> some View {
        return self.modifier(MediaImporterModifier(isPresented: isPresented, filter: filter, completion: completion))
    }
    
    /// Adds a media importer to the view, allowing the user to select multiple media files from the photo library.
    ///
    /// This modifier presents a `PhotosPicker` when tapped, enabling multiple file selection based on an optional filter.
    /// The selected media files are returned through the completion handler.
    ///
    /// - Parameters:
    ///   - maxSelection: The maximum number of media files a user can select (default is unlimited).
    ///   - filter: A `PHPickerFilter` to specify allowed media types (e.g., images, videos).
    ///   - buttonScale: A scaling factor for the button trigger (default is `0.75`).
    ///   - completion: A closure returning an array of selected `MediaFile` objects or an error.
    ///
    /// - Example:
    ///   ```swift
    ///   struct ContentView: View {
    ///       var body: some View {
    ///           Color.clear
    ///               .mediaImporter(maxSelection: 5, filter: .videos) { result in
    ///                   switch result {
    ///                   case .success(let files): print("Selected media count: \(files.count)")
    ///                   case .failure(let error): print("Error: \(error.localizedDescription)")
    ///                   }
    ///               }
    ///       }
    ///   }
    ///   ```
    ///
    /// - Returns: A modified `View` that supports multiple media selection.
    func mediaImporter(maxSelection: Int? = nil, filter: PHPickerFilter? = nil, buttonScale: CGFloat = 0.75, _ completion: @escaping (Result<[MediaFile], Error>) -> Void) -> some View {
        return self.modifier(MultiMediaImporterModifier(maxSelection: maxSelection, filter: filter, buttonScale: buttonScale, completion: completion))
    }
    
    /// Adds a media importer to the view, allowing the user to select multiple media files from the photo library.
    ///
    /// This version allows external control over the `PhotosPicker` presentation using a binding to `isPresented`.
    /// The selected media files are returned through the completion handler.
    ///
    /// - Parameters:
    ///   - isPresented: A binding controlling the visibility of the photos picker.
    ///   - maxSelection: The maximum number of media files a user can select (default is unlimited).
    ///   - filter: A `PHPickerFilter` to specify allowed media types (e.g., images, videos).
    ///   - completion: A closure returning an array of selected `MediaFile` objects or an error.
    ///
    /// - Example:
    ///   ```swift
    ///   struct ContentView: View {
    ///       @State var showMediaImporter = false
    ///       var body: some View {
    ///           Color.clear
    ///               .mediaImporter(isPresented: $showMediaImporter, maxSelection: 5) { result in
    ///                   switch result {
    ///                   case .success(let files): print("Selected media count: \(files.count)")
    ///                   case .failure(let error): print("Error: \(error.localizedDescription)")
    ///                   }
    ///               }
    ///       }
    ///   }
    ///   ```
    ///
    /// - Returns: A modified `View` that supports externally controlled multiple media selection.
    func mediaImporter(isPresented: Binding<Bool>, maxSelection: Int? = nil, filter: PHPickerFilter? = nil, _ completion: @escaping (Result<[MediaFile], Error>) -> Void) -> some View {
        return self.modifier(MultiMediaImporterModifier(isPresented: isPresented, maxSelection: maxSelection, filter: filter, completion: completion))
    }
}

// MARK: - Single Media Importer Modifier
@available(iOS 17.0, *)
private struct MediaImporterModifier: ViewModifier {
    enum Mode {
        case automatic
        case programmable
    }
    let mode: Mode
    var isPresented: Binding<Bool>?
    let filter: PHPickerFilter?
    var buttonScale: CGFloat?
    let completion: (Result<MediaFile, Error>) -> Void
    
    init(isPresented: Binding<Bool>, filter: PHPickerFilter?, completion: @escaping (Result<MediaFile, Error>) -> Void) {
        self.mode = .programmable
        self.isPresented = isPresented
        self.filter = filter
        self.buttonScale = nil
        self.completion = completion
    }
    
    init(filter: PHPickerFilter?, buttonScale: CGFloat, completion: @escaping (Result<MediaFile, Error>) -> Void) {
        self.mode = .automatic
        self.isPresented = nil
        self.filter = filter
        self.buttonScale = buttonScale
        self.completion = completion
    }
    
    @State private var selectedItem: PhotosPickerItem?
    @State private var internalIsPresented: Bool = false
    
    private var isActive: Binding<Bool> {
        return self.isPresented ?? Binding(get: { internalIsPresented }, set: { internalIsPresented = $0})
    }
    
    /// Modifies the view to add a button that triggers the media picker.
    func body(content: Content) -> some View {
        content
            .ifLetAnd(mode == .automatic, buttonScale, transform: { content, scale in
                content.button(scale: scale) { internalIsPresented.toggle() }
            })
            .photosPicker(isPresented: isActive, selection: $selectedItem, matching: filter, preferredItemEncoding: .compatible)
            .onChange(of: selectedItem) { _, _ in
                Task {
                    await processSelection()
                }
            }
    }

    /// Processes the selected media file and returns it via the completion handler.
    private func processSelection() async {
        guard let item = selectedItem else { return }
        selectedItem = nil
        
        if let media = await loadMedia(from: item) {
            completion(.success(media))
        } else {
            let error = NSError(domain: "MediaImporter", code: 0, userInfo: [NSLocalizedDescriptionKey: "Failed to load media"])
            completion(.failure(error))
        }
    }
    
    /// Loads a media file from a `PhotosPickerItem`.
    ///
    /// - Parameter item: The selected `PhotosPickerItem`.
    /// - Returns: A `MediaFile` if successful, otherwise `nil`.
    private func loadMedia(from item: PhotosPickerItem) async -> MediaFile? {
        do {
            guard let data = try await item.loadTransferable(type: Data.self),
                  let contentType = item.supportedContentTypes.first,
                  let fileExtension = contentType.preferredFilenameExtension else { return nil }
            
            let fileName = item.itemIdentifier ?? "ImportedMedia-\(Date.now.format("yyyy-MM-dd-HH-mm-ss"))"
            return try MediaFile(data: data, name: fileName, fileExtension: fileExtension)
        } catch {
            completion(.failure(error))
            return nil
        }
    }
}

// MARK: - Multiple Media Importer Modifier
@available(iOS 17.0, *)
private struct MultiMediaImporterModifier: ViewModifier {
    enum Mode {
        case automatic
        case programmable
    }
    let mode: Mode
    var isPresented: Binding<Bool>?
    let maxSelection: Int?
    let filter: PHPickerFilter?
    var buttonScale: CGFloat?
    let completion: (Result<[MediaFile], Error>) -> Void
    
    init(isPresented: Binding<Bool>, maxSelection: Int?, filter: PHPickerFilter?, completion: @escaping (Result<[MediaFile], Error>) -> Void) {
        self.mode = .programmable
        self.isPresented = isPresented
        self.maxSelection = maxSelection
        self.filter = filter
        self.buttonScale = nil
        self.completion = completion
    }
    
    init(maxSelection: Int?, filter: PHPickerFilter?, buttonScale: CGFloat, completion: @escaping (Result<[MediaFile], Error>) -> Void) {
        self.mode = .automatic
        self.isPresented = nil
        self.maxSelection = maxSelection
        self.filter = filter
        self.buttonScale = buttonScale
        self.completion = completion
    }
    
    @State private var selectedItems = [PhotosPickerItem]()
    @State private var internalIsPresented: Bool = false
    
    private var isActive: Binding<Bool> {
        return self.isPresented ?? Binding(get: { internalIsPresented }, set: { internalIsPresented = $0})
    }

    /// Modifies the view to add a button that triggers the multiple media picker.
    func body(content: Content) -> some View {
        content
            .ifLetAnd(mode == .automatic, buttonScale, transform: { content, scale in
                content.button(scale: scale) { internalIsPresented.toggle() }
            })
            .photosPicker(isPresented: isActive, selection: $selectedItems, maxSelectionCount: maxSelection, matching: filter, preferredItemEncoding: .compatible)
            .onChange(of: selectedItems) { _, _ in
                Task {
                    await processSelections()
                }
            }
    }
    
    /// Processes the selected media files and returns them via the completion handler.
    private func processSelections() async {
        guard !selectedItems.isEmpty else { return }
        
        var importedMedia = [MediaFile]()
        for item in selectedItems {
            if let mediaFile = await loadMediaFile(from: item) {
                importedMedia.append(mediaFile)
            }
        }
        
        selectedItems.removeAll()
        
        if importedMedia.isEmpty {
            let error = NSError(domain: "MultiMediaImporter", code: 0, userInfo: [NSLocalizedDescriptionKey: "No valid media selected"])
            completion(.failure(error))
        } else {
            completion(.success(importedMedia))
        }
    }
    
    /// Loads a media file from a `PhotosPickerItem`.
    ///
    /// - Parameter item: The selected `PhotosPickerItem`.
    /// - Returns: A `MediaFile` if successful, otherwise `nil`.
    private func loadMediaFile(from item: PhotosPickerItem) async -> MediaFile? {
        do {
            guard let data = try await item.loadTransferable(type: Data.self),
                  let contentType = item.supportedContentTypes.first,
                  let fileExtension = contentType.preferredFilenameExtension else { return nil }
            
            let fileName = item.itemIdentifier ?? "ImportedMedia-\(Date.now.format("yyyy-MM-dd-HH-mm-ss"))"
            return try MediaFile(data: data, name: fileName, fileExtension: fileExtension)
        } catch {
            completion(.failure(error))
            return nil
        }
    }
}
