<h1 align="center" id="title">SwiftUI-Utilities</h1>

<p align="center"><img src="https://socialify.git.ci/SattamAltwaim/SwiftUI-Utilities/image?language=1&amp;name=1&amp;owner=1&amp;theme=Auto" alt="project-image"></p>

<p id="description">SwiftUI-Utilities is a collection of SwiftUI components I made to streamline my iOS and macOS app development.</p>

<p align="center"><img src="https://img.shields.io/badge/iOS-17.0%2B-green" alt="shields"><img src="https://img.shields.io/badge/macOS-14.0%2B-green" alt="shields"><img src="https://img.shields.io/badge/Built_with-SwiftUI-purple" alt="shields"><img src="https://img.shields.io/badge/Made_with-%3C3-red" alt="shields"><img src="https://img.shields.io/badge/Install_using-SPM-blue" alt="shields"></p>

<h2>My apps that use SwiftUI-Utilities:</h2>

<p align="center"><img src="https://github.com/SattamAltwaim/SwiftUI-Utilities/blob/assets/Screenshots.png?raw=true" alt="screenshots"></p>
  
<h2>🧐 Features</h2>

Some of the highlights of **SwiftUI-Utilities**:

- **Cross-platform support**: Works seamlessly on both iOS and macOS  
- Beautifully customizable and consistent button components  
- Easy access to device screen size and corner radius  
- Retrieve view frame and on-screen position with ease  
- Customizable `ScrollView` with scroll offset tracking  
- Subtle error shake animation with haptic feedback  
- Conditional view modifiers for cleaner code  
- Codable `Color`, Hex to `Color`, and access to Light/Dark mode `Color` variants
- Titles, Subtitles, Typography and more...

> **Note:**  
> This package includes [**FileImporters**](https://github.com/SattamAltwaim/FileImporters.git) as a dependency.  
> For more details, visit the [FileImporters GitHub repository](https://github.com/SattamAltwaim/FileImporters.git).

## Devices and adaptive layout

The package supports iOS 17, Mac Catalyst 17 and macOS 14 with Swift 6. It uses native scroll geometry and zoom navigation when available and keeps compatible behavior on the minimum systems.

```swift
import SwiftUI_Utilities

@MainActor
func displayInfo() {
    print(DeviceInfo.modelName)
    print(DeviceScreen.displayCornerRadius(defaultValue: 0))
    print(DeviceScreen.displayCornerRadii())
}
```

- `UIDevice.modelName` and `DeviceInfo.modelName` share a hardware identifier table. Simulator names keep the `Simulator ` prefix. Unknown hardware keeps its identifier.
- New phone and tablet radii come from the display profiles in Xcode 27.3. They are estimates in points. Square screens, Macs and unknown models use the caller's fallback. On iPhone Duo the scalar value uses the larger corner. The pair gives left and right radii in native portrait coordinates. The outer screen uses 8 and 59 points, and the inner screen uses 55 points on both sides.
- Use `.fitForLargeScreen()` for a view that responds to its own size class. For shapes that follow a window's live corners, use [ConcentricRectangle](https://developer.apple.com/documentation/swiftui/concentricrectangle) on iOS 26 or later. Apple's [iPhone Duo guide](https://developer.apple.com/videos/play/tech-talks/111461/) covers resizing and asymmetric safe areas.
- For future table updates, compare [iPhone names](https://support.apple.com/108044), [iPad names](https://support.apple.com/108043) and [Mac identifiers](https://support.apple.com/102767) with Xcode's simulator profiles. Add each new identifier and its display data together in `DeviceModelName.swift`.

<h2>🛠️ Installation Steps:</h2>

<p>1. Open Xcode and navigate to File &gt; Swift Packages &gt; Add Package Dependency</p>

<p>2. Enter the repository URL:</p>

```
https://github.com/SattamAltwaim/SwiftUI-Utilities.git
```

<p>3. Follow the prompts to complete the installation.</p>

<h2>🛡️ License:</h2>

This project is licensed under the MIT Licence
