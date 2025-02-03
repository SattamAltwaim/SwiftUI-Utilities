//
//  ImageImporter.swift
//  SwiftUI-Utilities
//
//  Created by Sattam Altwaim on 30/01/2025.
//

import Foundation
import SwiftUI
import PhotosUI

// MARK: - Image Importer Extension

@available(iOS 17.0, *)
extension View {
    /// Adds an image importer to the view, allowing the user to select a single image from the photo library.
    ///
    /// This modifier presents a `PhotosPicker` when tapped, enabling image selection.
    /// The selected image is returned through the completion handler.
    ///
    /// - Parameters:
    ///   - buttonScale: A scaling factor for the button trigger (default is `0.75`).
    ///   - completion: A closure that returns the selected `UIImage` or an error.
    ///
    /// - Example:
    ///   ```swift
    ///   struct ContentView: View {
    ///       var body: some View {
    ///           Color.clear
    ///               .imageImporter { result in
    ///                   switch result {
    ///                   case .success(let image): print("Selected image: \(image)")
    ///                   case .failure(let error): print("Error: \(error.localizedDescription)")
    ///                   }
    ///               }
    ///       }
    ///   }
    ///   ```
    ///
    /// - Returns: A modified `View` that supports single image selection.
    func imageImporter(buttonScale: CGFloat = 0.75, _ completion: @escaping (Result<UIImage, Error>) -> Void) -> some View {
        return self.modifier(ImageImporterModifier(buttonScale: buttonScale, completion: completion))
    }
    
    /// Adds an image importer to the view, allowing the user to select a single image from the photo library.
    ///
    /// This version allows external control over the `PhotosPicker` presentation using a binding to `isPresented`.
    /// The selected image is returned through the completion handler.
    ///
    /// - Parameters:
    ///   - isPresented: A binding controlling the visibility of the photos picker.
    ///   - completion: A closure that returns the selected `UIImage` or an error.
    ///
    /// - Example:
    ///   ```swift
    ///   struct ContentView: View {
    ///       @State var showImageImporter = false
    ///       var body: some View {
    ///           Color.clear
    ///               .imageImporter(isPresented: $showImageImporter) { result in
    ///                   switch result {
    ///                   case .success(let image): print("Selected image: \(image)")
    ///                   case .failure(let error): print("Error: \(error.localizedDescription)")
    ///                   }
    ///               }
    ///       }
    ///   }
    ///   ```
    ///
    /// - Returns: A modified `View` that supports externally controlled single image selection.
    func imageImporter(isPresented: Binding<Bool>, _ completion: @escaping (Result<UIImage, Error>) -> Void) -> some View {
        return self.modifier(ImageImporterModifier(isPresented: isPresented, completion: completion))
    }
    
    /// Adds an image importer to the view, allowing the user to select multiple images from the photo library.
    ///
    /// This modifier presents a `PhotosPicker` when tapped, enabling multiple image selection.
    /// The selected images are returned through the completion handler.
    ///
    /// - Parameters:
    ///   - maxSelection: The maximum number of images a user can select (default is unlimited).
    ///   - buttonScale: A scaling factor for the button trigger (default is `0.75`).
    ///   - completion: A closure that returns an array of selected `UIImage` objects or an error.
    ///
    /// - Example:
    ///   ```swift
    ///   struct ContentView: View {
    ///       var body: some View {
    ///           Color.clear
    ///               .imageImporter(maxSelection: 5) { result in
    ///                   switch result {
    ///                   case .success(let images): print("Selected images: \(images.count)")
    ///                   case .failure(let error): print("Error: \(error.localizedDescription)")
    ///                   }
    ///               }
    ///       }
    ///   }
    ///   ```
    ///
    /// - Returns: A modified `View` that supports multiple image selection.
    func imageImporter(maxSelection: Int? = nil, buttonScale: CGFloat = 0.75, _ completion: @escaping (Result<[UIImage], Error>) -> Void) -> some View  {
        return self.modifier(MultiImageImporterModifier(maxSelection: maxSelection, buttonScale: buttonScale, completion: completion))
    }
    
    /// Adds an image importer to the view, allowing the user to select multiple images from the photo library.
    ///
    /// This version allows external control over the `PhotosPicker` presentation using a binding to `isPresented`.
    /// The selected images are returned through the completion handler.
    ///
    /// - Parameters:
    ///   - isPresented: A binding controlling the visibility of the photos picker.
    ///   - maxSelection: The maximum number of images a user can select (default is unlimited).
    ///   - completion: A closure that returns an array of selected `UIImage` objects or an error.
    ///
    /// - Example:
    ///   ```swift
    ///   struct ContentView: View {
    ///       @State var showImageImporter = false
    ///       var body: some View {
    ///           Color.clear
    ///               .imageImporter(isPresented: $showImageImporter, maxSelection: 5) { result in
    ///                   switch result {
    ///                   case .success(let images): print("Selected images: \(images.count)")
    ///                   case .failure(let error): print("Error: \(error.localizedDescription)")
    ///                   }
    ///               }
    ///       }
    ///   }
    ///   ```
    ///
    /// - Returns: A modified `View` that supports externally controlled multiple image selection.
    func imageImporter(isPresented: Binding<Bool>, maxSelection: Int? = nil, _ completion: @escaping (Result<[UIImage], Error>) -> Void) -> some View {
        return self.modifier(MultiImageImporterModifier(isPresented: isPresented, maxSelection: maxSelection, completion: completion))
    }
}

// MARK: - Single Image Importer Modifier

@available(iOS 17.0, *)
private struct ImageImporterModifier: ViewModifier {
    enum Mode {
        case automatic
        case programmable
    }
    let mode: Mode
    var isPresented: Binding<Bool>?
    var buttonScale: CGFloat?
    let completion: (Result<UIImage, Error>) -> Void
    
    init(isPresented: Binding<Bool>, completion: @escaping (Result<UIImage, Error>) -> Void) {
        self.mode = .programmable
        self.isPresented = isPresented
        self.buttonScale = nil
        self.completion = completion
    }
    
    init(buttonScale: CGFloat, completion: @escaping (Result<UIImage, Error>) -> Void) {
        self.mode = .automatic
        self.isPresented = nil
        self.buttonScale = buttonScale
        self.completion = completion
    }
    
    @State private var selectedItem: PhotosPickerItem?
    @State private var internalIsPresented: Bool = false
    
    private var isActive: Binding<Bool> {
        return self.isPresented ?? Binding(get: { internalIsPresented }, set: { internalIsPresented = $0})
    }

    /// Modifies the view to add a button that triggers the image picker.
    func body(content: Content) -> some View {
        content
            .ifLetAnd(mode == .automatic, buttonScale, transform: { content, scale in
                content.button(scale: scale) { internalIsPresented.toggle() }
            })
            .photosPicker(isPresented: isActive, selection: $selectedItem, matching: .images, preferredItemEncoding: .compatible)
            .onChange(of: selectedItem) { _, _ in
                Task {
                    await processSelection()
                }
            }
    }
    
    /// Processes the selected image and returns it via the completion handler.
    private func processSelection() async {
        guard let item = selectedItem else { return }
        selectedItem = nil
        
        if let image = await loadImage(from: item) {
            completion(.success(image))
        } else {
            let error = NSError(domain: "ImageImporter", code: 0, userInfo: [NSLocalizedDescriptionKey : "Failed to load image"])
            completion(.failure(error))
        }
    }
    
    /// Loads an image from a `PhotosPickerItem`.
    ///
    /// - Parameter item: The selected `PhotosPickerItem`.
    /// - Returns: A `UIImage` if successful, otherwise `nil`.
    private func loadImage(from item: PhotosPickerItem) async -> UIImage? {
        do {
            guard let imageData = try await item.loadTransferable(type: Data.self) else { return nil }
            return UIImage(data: imageData)
        } catch {
            completion(.failure(error))
            return nil
        }
    }
}

// MARK: - Multiple Image Importer Modifier

@available(iOS 17.0, *)
private struct MultiImageImporterModifier: ViewModifier {
    enum Mode {
        case automatic
        case programmable
    }
    let mode: Mode
    var isPresented: Binding<Bool>?
    let maxSelection: Int?
    var buttonScale: CGFloat?
    let completion: (Result<[UIImage], Error>) -> Void
    
    init(isPresented: Binding<Bool>, maxSelection: Int?, completion: @escaping (Result<[UIImage], Error>) -> Void) {
        self.mode = .programmable
        self.isPresented = isPresented
        self.maxSelection = maxSelection
        self.buttonScale = nil
        self.completion = completion
    }
    
    init(maxSelection: Int?, buttonScale: CGFloat, completion: @escaping (Result<[UIImage], Error>) -> Void) {
        self.mode = .automatic
        self.isPresented = nil
        self.maxSelection = maxSelection
        self.buttonScale = buttonScale
        self.completion = completion
    }
    
    @State private var selectedItems: [PhotosPickerItem] = []
    @State private var internalIsPresented: Bool = false
    
    private var isActive: Binding<Bool> {
        return self.isPresented ?? Binding(get: { internalIsPresented }, set: { internalIsPresented = $0})
    }

    /// Modifies the view to add a button that triggers the multiple image picker.
    func body(content: Content) -> some View {
        content
            .ifLetAnd(mode == .automatic, buttonScale, transform: { content, scale in
                content.button(scale: scale) { internalIsPresented.toggle() }
            })
            .photosPicker(isPresented: isActive, selection: $selectedItems, maxSelectionCount: maxSelection, matching: .images, preferredItemEncoding: .compatible)
            .onChange(of: selectedItems) { _, _ in
                Task {
                    await processSelections()
                }
            }
    }
    
    /// Processes the selected images and returns them via the completion handler.
    private func processSelections() async {
        guard !selectedItems.isEmpty else { return }
        
        var importedImages = [UIImage]()
        for item in selectedItems {
            if let image = await loadImage(from: item) {
                importedImages.append(image)
            }
        }
        
        selectedItems.removeAll()
        
        if importedImages.isEmpty {
            let error = NSError(domain: "MultiImageImporter", code: 0, userInfo: [NSLocalizedDescriptionKey : "No valid images selected"])
            completion(.failure(error))
        } else {
            completion(.success(importedImages))
        }
    }
    
    /// Loads an image from a `PhotosPickerItem`.
    ///
    /// - Parameter item: The selected `PhotosPickerItem`.
    /// - Returns: A `UIImage` if successful, otherwise `nil`.
    private func loadImage(from item: PhotosPickerItem) async -> UIImage? {
        do {
            guard let imageData = try await item.loadTransferable(type: Data.self) else { return nil }
            return UIImage(data: imageData)
        } catch {
            completion(.failure(error))
            return nil
        }
    }
}
