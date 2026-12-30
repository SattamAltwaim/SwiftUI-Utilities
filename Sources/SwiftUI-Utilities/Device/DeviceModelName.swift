//
//  DeviceModelName.swift
//  SwiftUI-Utilities
//
//  Originally adapted from a highly regarded answer by HAS on Stack Overflow.
//  Source: https://stackoverflow.com/a/26962452
//

import Darwin
import Foundation
#if canImport(UIKit)
import UIKit
#endif

/// One entry per model keeps display metadata independent of marketing-name spelling.
/// New iPhone and iPad identifiers and radii (points) come from Xcode 27.3's
/// CoreSimulator profiles. Earlier iPhone measurements retain the values from
/// https://github.com/kylebshr/ScreenCorners.
/// Mac identifiers follow https://support.apple.com/102767 and its model lists.
struct DeviceModel: Sendable {
    let name: String
    let radius: CGFloat?

    init(_ name: String, radius: CGFloat? = nil) {
        self.name = name
        self.radius = radius
    }

    static func lookup(_ identifier: String) -> Self {
        switch identifier {
        // MARK: - iPod touch
        case "iPod5,1": .init("iPod touch (5th generation)")
        case "iPod7,1": .init("iPod touch (6th generation)")
        case "iPod9,1": .init("iPod touch (7th generation)")
        // MARK: - iPhone
        case "iPhone3,1", "iPhone3,2", "iPhone3,3": .init("iPhone 4")
        case "iPhone4,1": .init("iPhone 4s")
        case "iPhone5,1", "iPhone5,2": .init("iPhone 5")
        case "iPhone5,3", "iPhone5,4": .init("iPhone 5c")
        case "iPhone6,1", "iPhone6,2": .init("iPhone 5s")
        case "iPhone7,2": .init("iPhone 6")
        case "iPhone7,1": .init("iPhone 6 Plus")
        case "iPhone8,1": .init("iPhone 6s")
        case "iPhone8,2": .init("iPhone 6s Plus")
        case "iPhone9,1", "iPhone9,3": .init("iPhone 7")
        case "iPhone9,2", "iPhone9,4": .init("iPhone 7 Plus")
        case "iPhone10,1", "iPhone10,4": .init("iPhone 8")
        case "iPhone10,2", "iPhone10,5": .init("iPhone 8 Plus")
        case "iPhone10,3", "iPhone10,6": .init("iPhone X", radius: 39)
        case "iPhone11,2": .init("iPhone XS", radius: 39)
        case "iPhone11,4", "iPhone11,6": .init("iPhone XS Max", radius: 39)
        case "iPhone11,8": .init("iPhone XR", radius: 41.5)
        case "iPhone12,1": .init("iPhone 11", radius: 41.5)
        case "iPhone12,3": .init("iPhone 11 Pro", radius: 39)
        case "iPhone12,5": .init("iPhone 11 Pro Max", radius: 39)
        case "iPhone13,1": .init("iPhone 12 mini", radius: 44)
        case "iPhone13,2": .init("iPhone 12", radius: 47.33)
        case "iPhone13,3": .init("iPhone 12 Pro", radius: 47.33)
        case "iPhone13,4": .init("iPhone 12 Pro Max", radius: 53.33)
        case "iPhone14,4": .init("iPhone 13 mini", radius: 44)
        case "iPhone14,5": .init("iPhone 13", radius: 47.33)
        case "iPhone14,2": .init("iPhone 13 Pro", radius: 47.33)
        case "iPhone14,3": .init("iPhone 13 Pro Max", radius: 53.33)
        case "iPhone14,7": .init("iPhone 14", radius: 47.33)
        case "iPhone14,8": .init("iPhone 14 Plus", radius: 53.33)
        case "iPhone15,2": .init("iPhone 14 Pro", radius: 55)
        case "iPhone15,3": .init("iPhone 14 Pro Max", radius: 55)
        case "iPhone15,4": .init("iPhone 15", radius: 55)
        case "iPhone15,5": .init("iPhone 15 Plus", radius: 55)
        case "iPhone16,1": .init("iPhone 15 Pro", radius: 55)
        case "iPhone16,2": .init("iPhone 15 Pro Max", radius: 55)
        case "iPhone17,3": .init("iPhone 16", radius: 55)
        case "iPhone17,4": .init("iPhone 16 Plus", radius: 55)
        case "iPhone17,1": .init("iPhone 16 Pro", radius: 62)
        case "iPhone17,2": .init("iPhone 16 Pro Max", radius: 62)
        case "iPhone17,5": .init("iPhone 16e", radius: 47.33)
        case "iPhone18,3": .init("iPhone 17", radius: 62)
        case "iPhone18,4": .init("iPhone Air", radius: 62)
        case "iPhone18,1": .init("iPhone 17 Pro", radius: 62)
        case "iPhone18,2": .init("iPhone 17 Pro Max", radius: 62)
        case "iPhone18,5": .init("iPhone 17e", radius: 47.33)
        case "iPhone19,2": .init("iPhone 18 Pro", radius: 62)
        case "iPhone19,3", "iPhone19,7": .init("iPhone 18 Pro Max", radius: 62)
        case "iPhone19,4": .init("iPhone Duo", radius: 59)
        case "iPhone8,4": .init("iPhone SE")
        case "iPhone12,8": .init("iPhone SE (2nd generation)")
        case "iPhone14,6": .init("iPhone SE (3rd generation)")
        // MARK: - iPad
        case "iPad2,1", "iPad2,2", "iPad2,3", "iPad2,4": .init("iPad 2")
        case "iPad3,1", "iPad3,2", "iPad3,3": .init("iPad (3rd generation)")
        case "iPad3,4", "iPad3,5", "iPad3,6": .init("iPad (4th generation)")
        case "iPad6,11", "iPad6,12": .init("iPad (5th generation)")
        case "iPad7,5", "iPad7,6": .init("iPad (6th generation)")
        case "iPad7,11", "iPad7,12": .init("iPad (7th generation)")
        case "iPad11,6", "iPad11,7": .init("iPad (8th generation)")
        case "iPad12,1", "iPad12,2": .init("iPad (9th generation)")
        case "iPad13,18", "iPad13,19": .init("iPad (10th generation)", radius: 25)
        case "iPad15,7", "iPad15,8": .init("iPad (A16)", radius: 25)
        // MARK: - iPad Air
        case "iPad4,1", "iPad4,2", "iPad4,3": .init("iPad Air")
        case "iPad5,3", "iPad5,4": .init("iPad Air 2")
        case "iPad11,3", "iPad11,4": .init("iPad Air (3rd generation)", radius: 18)
        case "iPad13,1", "iPad13,2": .init("iPad Air (4th generation)", radius: 18)
        case "iPad13,16", "iPad13,17": .init("iPad Air (5th generation)", radius: 18)
        case "iPad14,8", "iPad14,9": .init("iPad Air (11-inch) (M2)", radius: 18)
        case "iPad14,10", "iPad14,11": .init("iPad Air (13-inch) (M2)", radius: 18)
        case "iPad15,3", "iPad15,4": .init("iPad Air (11-inch) (M3)", radius: 18)
        case "iPad15,5", "iPad15,6": .init("iPad Air (13-inch) (M3)", radius: 18)
        case "iPad16,8", "iPad16,9": .init("iPad Air (11-inch) (M4)", radius: 18)
        case "iPad16,10", "iPad16,11": .init("iPad Air (13-inch) (M4)", radius: 18)
        // MARK: - iPad mini
        case "iPad2,5", "iPad2,6", "iPad2,7": .init("iPad mini")
        case "iPad4,4", "iPad4,5", "iPad4,6": .init("iPad mini 2")
        case "iPad4,7", "iPad4,8", "iPad4,9": .init("iPad mini 3")
        case "iPad5,1", "iPad5,2": .init("iPad mini 4")
        case "iPad11,1", "iPad11,2": .init("iPad mini (5th generation)")
        case "iPad14,1", "iPad14,2": .init("iPad mini (6th generation)", radius: 21.5)
        case "iPad16,1", "iPad16,2": .init("iPad mini (A17 Pro)", radius: 21.5)
        case "iPad19,1", "iPad19,2": .init("iPad mini (A20 Pro)", radius: 47)
        // MARK: - iPad Pro
        case "iPad6,3", "iPad6,4": .init("iPad Pro (9.7-inch)")
        case "iPad7,3", "iPad7,4": .init("iPad Pro (10.5-inch)")
        case "iPad8,1", "iPad8,2", "iPad8,3", "iPad8,4": .init("iPad Pro (11-inch) (1st generation)", radius: 18)
        case "iPad8,9", "iPad8,10": .init("iPad Pro (11-inch) (2nd generation)", radius: 18)
        case "iPad13,4", "iPad13,5", "iPad13,6", "iPad13,7": .init("iPad Pro (11-inch) (3rd generation)", radius: 18)
        case "iPad14,3", "iPad14,4": .init("iPad Pro (11-inch) (4th generation)", radius: 18)
        case "iPad16,3", "iPad16,4": .init("iPad Pro (11-inch) (M4)", radius: 30)
        case "iPad17,1", "iPad17,2": .init("iPad Pro (11-inch) (M5)", radius: 30)
        case "iPad6,7", "iPad6,8": .init("iPad Pro (12.9-inch) (1st generation)")
        case "iPad7,1", "iPad7,2": .init("iPad Pro (12.9-inch) (2nd generation)")
        case "iPad8,5", "iPad8,6", "iPad8,7", "iPad8,8": .init("iPad Pro (12.9-inch) (3rd generation)", radius: 18)
        case "iPad8,11", "iPad8,12": .init("iPad Pro (12.9-inch) (4th generation)", radius: 18)
        case "iPad13,8", "iPad13,9", "iPad13,10", "iPad13,11": .init("iPad Pro (12.9-inch) (5th generation)", radius: 18)
        case "iPad14,5", "iPad14,6": .init("iPad Pro (12.9-inch) (6th generation)", radius: 18)
        case "iPad16,5", "iPad16,6": .init("iPad Pro (13-inch) (M4)", radius: 30)
        case "iPad17,3", "iPad17,4": .init("iPad Pro (13-inch) (M5)", radius: 30)
        // MARK: - Other devices
        case "AppleTV5,3": .init("Apple TV")
        case "AppleTV6,2": .init("Apple TV 4K")
        case "AppleTV11,1": .init("Apple TV 4K (2nd generation)")
        case "AppleTV14,1": .init("Apple TV 4K (3rd generation)")
        case "AppleTV18,1": .init("Apple TV 4K (4th generation)")
        case "AudioAccessory1,1", "AudioAccessory1,2": .init("HomePod")
        case "AudioAccessory5,1": .init("HomePod mini")
        case "AudioAccessory6,1": .init("HomePod (2nd generation)")
        case "AudioAccessory11,1": .init("HomePod mini 2")
        case "RealityDevice14,1": .init("Apple Vision Pro")
        // MARK: - Mac Studio and Mac Pro
        case "Mac13,1": .init("Mac Studio (M1 Max)")
        case "Mac13,2": .init("Mac Studio (M1 Ultra)")
        case "Mac14,13": .init("Mac Studio (M2 Max)")
        case "Mac14,14": .init("Mac Studio (M2 Ultra)")
        case "Mac16,9": .init("Mac Studio (M4 Max)")
        case "Mac15,14": .init("Mac Studio (M3 Ultra)")
        case "Mac17,14": .init("Mac Studio (M5 Max)")
        case "Mac17,15": .init("Mac Studio (M5 Ultra)")
        case "MacPro7,1": .init("Mac Pro (2019)")
        case "Mac14,8": .init("Mac Pro (M2 Ultra)")
        // MARK: - MacBook Neo and MacBook Air
        case "Mac17,5": .init("MacBook Neo (13-inch, A18 Pro, 2026)")
        case "MacBookAir10,1": .init("MacBook Air (M1, 2020)")
        case "Mac14,2": .init("MacBook Air (M2, 2022)")
        case "Mac14,15": .init("MacBook Air (15-inch, M2, 2023)")
        case "Mac15,12": .init("MacBook Air (13-inch, M3, 2024)")
        case "Mac15,13": .init("MacBook Air (15-inch, M3, 2024)")
        case "Mac16,12": .init("MacBook Air (13-inch, M4, 2025)")
        case "Mac16,13": .init("MacBook Air (15-inch, M4, 2025)")
        case "Mac17,3": .init("MacBook Air (13-inch, M5, 2026)")
        case "Mac17,4": .init("MacBook Air (15-inch, M5, 2026)")
        // MARK: - MacBook Pro
        case "MacBookPro17,1": .init("MacBook Pro (13-inch, M1, 2020)")
        case "MacBookPro18,1": .init("MacBook Pro (16-inch, M1 Pro, 2021)")
        case "MacBookPro18,2": .init("MacBook Pro (16-inch, M1 Max, 2021)")
        case "MacBookPro18,3": .init("MacBook Pro (14-inch, M1 Pro, 2021)")
        case "MacBookPro18,4": .init("MacBook Pro (14-inch, M1 Max, 2021)")
        case "Mac14,7": .init("MacBook Pro (13-inch, M2, 2022)")
        case "Mac14,9": .init("MacBook Pro (14-inch, M2 Pro, 2023)")
        case "Mac14,10": .init("MacBook Pro (16-inch, M2 Pro, 2023)")
        case "Mac14,5": .init("MacBook Pro (14-inch, M2 Max, 2023)")
        case "Mac14,6": .init("MacBook Pro (16-inch, M2 Max, 2023)")
        case "Mac15,3": .init("MacBook Pro (14-inch, M3, 2023)")
        case "Mac15,6": .init("MacBook Pro (14-inch, M3 Pro, 2023)")
        case "Mac15,7": .init("MacBook Pro (16-inch, M3 Pro, 2023)")
        case "Mac15,8", "Mac15,10": .init("MacBook Pro (14-inch, M3 Max, 2023)")
        case "Mac15,9", "Mac15,11": .init("MacBook Pro (16-inch, M3 Max, 2023)")
        case "Mac16,1": .init("MacBook Pro (14-inch, M4, 2024)")
        case "Mac16,6": .init("MacBook Pro (14-inch, M4 Pro, 2024)")
        case "Mac16,7": .init("MacBook Pro (16-inch, M4 Pro, 2024)")
        case "Mac16,8": .init("MacBook Pro (14-inch, M4 Max, 2024)")
        case "Mac16,5": .init("MacBook Pro (16-inch, M4 Max, 2024)")
        case "Mac17,2": .init("MacBook Pro (14-inch, M5, 2025)")
        case "Mac17,7": .init("MacBook Pro (14-inch, M5 Pro, 2026)")
        case "Mac17,6": .init("MacBook Pro (16-inch, M5 Pro, 2026)")
        case "Mac17,9": .init("MacBook Pro (14-inch, M5 Max, 2026)")
        case "Mac17,8": .init("MacBook Pro (16-inch, M5 Max, 2026)")
        case "Mac17,11": .init("MacBook Pro (14-inch PROLED XDR, M5 Pro, 2026)")
        case "Mac17,10": .init("MacBook Pro (16-inch PROLED XDR, M5 Pro, 2026)")
        case "Mac17,13": .init("MacBook Pro (14-inch PROLED XDR, M5 Max, 2026)")
        case "Mac17,12": .init("MacBook Pro (16-inch PROLED XDR, M5 Max, 2026)")
        case "Mac18,1": .init("MacBook Pro (14-inch, M6, 2026)")
        // MARK: - iMac and Mac mini
        case "iMac21,1", "iMac21,2": .init("iMac (24-inch, M1, 2021)")
        case "Mac15,4", "Mac15,5": .init("iMac (24-inch, M3, 2023)")
        case "Mac16,2", "Mac16,3": .init("iMac (24-inch, M4, 2024)")
        case "Mac18,3", "Mac18,4": .init("iMac (24-inch, M6, 2026)")
        case "Macmini9,1": .init("Mac mini (M1, 2020)")
        case "Mac14,3": .init("Mac mini (M2, 2023)")
        case "Mac14,12": .init("Mac mini (M2 Pro, 2023)")
        case "Mac16,10": .init("Mac mini (M4, 2024)")
        case "Mac16,11": .init("Mac mini (M4 Pro, 2024)")
        case "Mac18,5": .init("Mac mini (M6, 2026)")
        case "Mac17,16": .init("Mac mini (M5 Pro, 2026)")
        default: .init(identifier)
        }
    }
}

public struct DeviceInfo {
    static let identifier: String = {
        #if targetEnvironment(simulator)
        return ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"] ?? "iOS"
        #elseif os(macOS) || targetEnvironment(macCatalyst)
        // uname returns the CPU architecture on a Mac.
        var size = 0
        guard sysctlbyname("hw.model", nil, &size, nil, 0) == 0, size > 0 else { return "Mac" }
        var bytes = [UInt8](repeating: 0, count: size)
        guard sysctlbyname("hw.model", &bytes, &size, nil, 0) == 0 else { return "Mac" }
        return String(decoding: bytes.prefix { $0 != 0 }, as: UTF8.self)
        #else
        var info = utsname()
        uname(&info)
        return withUnsafeBytes(of: info.machine) { bytes in
            String(decoding: bytes.prefix { $0 != 0 }, as: UTF8.self)
        }
        #endif
    }()

    static let model = DeviceModel.lookup(identifier)

    /// Unknown hardware retains its identifier. Simulator names include the "Simulator " prefix.
    public static let modelName: String = {
        #if targetEnvironment(simulator)
        return "Simulator " + model.name
        #else
        return model.name
        #endif
    }()

    public static var deviceModelName: String { modelName }
}

#if canImport(UIKit)
public extension UIDevice {
    static let modelName = DeviceInfo.modelName
}
#endif
