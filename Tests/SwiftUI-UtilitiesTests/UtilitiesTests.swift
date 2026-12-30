import Foundation
import SwiftUI
import Testing
@testable import SwiftUI_Utilities

@Test func recentPhones() {
    let models: [(String, String, CGFloat)] = [
        ("iPhone17,5", "iPhone 16e", 47.33),
        ("iPhone18,1", "iPhone 17 Pro", 62),
        ("iPhone18,2", "iPhone 17 Pro Max", 62),
        ("iPhone18,3", "iPhone 17", 62),
        ("iPhone18,4", "iPhone Air", 62),
        ("iPhone18,5", "iPhone 17e", 47.33),
        ("iPhone19,2", "iPhone 18 Pro", 62),
        ("iPhone19,3", "iPhone 18 Pro Max", 62),
        ("iPhone19,7", "iPhone 18 Pro Max", 62),
        ("iPhone19,4", "iPhone Duo", 59)
    ]
    for (id, name, radius) in models {
        #expect(DeviceModel.lookup(id).name == name)
        #expect(DeviceModel.lookup(id).radius == radius)
    }
}

@Test func tabletVariantsShareMetadata() {
    let models: [(String, String, String, CGFloat)] = [
        ("iPad15,7", "iPad15,8", "iPad (A16)", 25),
        ("iPad15,3", "iPad15,4", "iPad Air (11-inch) (M3)", 18),
        ("iPad15,5", "iPad15,6", "iPad Air (13-inch) (M3)", 18),
        ("iPad16,8", "iPad16,9", "iPad Air (11-inch) (M4)", 18),
        ("iPad16,10", "iPad16,11", "iPad Air (13-inch) (M4)", 18),
        ("iPad17,1", "iPad17,2", "iPad Pro (11-inch) (M5)", 30),
        ("iPad17,3", "iPad17,4", "iPad Pro (13-inch) (M5)", 30),
        ("iPad19,1", "iPad19,2", "iPad mini (A20 Pro)", 47)
    ]
    for (wifi, cellular, name, radius) in models {
        for id in [wifi, cellular] {
            #expect(DeviceModel.lookup(id).name == name)
            #expect(DeviceModel.lookup(id).radius == radius)
        }
    }
}

@Test func screenFallbacksAndDualDisplays() {
    let outer = DeviceScreen.corners(for: "iPhone19,4", nativeSize: CGSize(width: 1398, height: 2034), defaultValue: 0)
    #expect(outer.left == 8 && outer.right == 59)
    let inner = DeviceScreen.corners(for: "iPhone19,4", nativeSize: CGSize(width: 2853, height: 2007), defaultValue: 0)
    #expect(inner.left == 55 && inner.right == 55)
    #expect(DeviceModel.lookup("iPhone99,1").name == "iPhone99,1")
    for id in ["iPhone99,1", "iPhone14,6", "Mac17,2"] {
        #expect(DeviceScreen.corners(for: id, nativeSize: nil, defaultValue: 13).left == 13)
    }
    #expect(DeviceModel.lookup("iPhone13,2").radius == 47.33)
    #expect(DeviceModel.lookup("iPhone17,1").radius == 62)
}

@Test func macFamilies() {
    #expect(DeviceModel.lookup("Mac15,8").name == "MacBook Pro (14-inch, M3 Max, 2023)")
    #expect(DeviceModel.lookup("Mac17,5").name.hasPrefix("MacBook Neo"))
    #expect(DeviceModel.lookup("Mac17,3").name == "MacBook Air (13-inch, M5, 2026)")
    #expect(DeviceModel.lookup("Mac17,15").name == "Mac Studio (M5 Ultra)")
    #expect(DeviceModel.lookup("Mac18,1").name == "MacBook Pro (14-inch, M6, 2026)")
    #expect(DeviceModel.lookup("Mac18,4").name == "iMac (24-inch, M6, 2026)")
    #expect(DeviceModel.lookup("Mac18,5").name == "Mac mini (M6, 2026)")
}

@MainActor @Test func runtimeModel() {
    #if targetEnvironment(simulator)
    let id = ProcessInfo.processInfo.environment["SIMULATOR_MODEL_IDENTIFIER"] ?? "iOS"
    #expect(UIDevice.modelName == "Simulator " + DeviceModel.lookup(id).name)
    #expect(UIScreen.displayCornerRadius() == DeviceScreen.displayCornerRadius())
    #elseif os(macOS)
    #expect(DeviceInfo.identifier.hasPrefix("Mac") || DeviceInfo.identifier.hasPrefix("iMac") || DeviceInfo.identifier.hasPrefix("VirtualMac"))
    #expect(ScreenInfo.displayCornerRadius(defaultValue: 7) == 7)
    #endif
    #expect(DeviceInfo.modelName == DeviceInfo.deviceModelName)
}

@Test func colorRoundTrips() throws {
    let color = try #require(Color(hex: "#AABBCC80"))
    let data = try JSONEncoder().encode(color)
    #expect(try JSONDecoder().decode(Color.self, from: data).hex() == "AABBCC80")
    let legacy = Data(#"{"red":1,"green":0,"blue":0}"#.utf8)
    #expect(try JSONDecoder().decode(Color.self, from: legacy).hex() == "FF0000")
    #expect(Color(hex: "00ffGG") == nil)
    #expect(Color(hex: "00#ff00") == nil)
}

@MainActor @Test func progressIsBounded() {
    #expect(CircularProgressView(part: 1, whole: 0).fraction == 0)
    #expect(CircularProgressView(part: .nan, whole: 1).fraction == 0)
    #expect(CircularProgressView(part: 2, whole: 1).fraction == 1)
    #expect(StepsIndicatorView(totalSteps: -2, currentStep: 1).totalSteps == 0)
    #expect(StepsIndicatorView(totalSteps: 3, currentStep: 8).currentStep == 3)
}

// Compile the client-facing modifiers at the package's minimum deployment targets.
private struct ComponentUsage: View {
    @Environment(\.safeAreaInsets) var insets
    @State private var failed = false

    var body: some View {
        TrackableScrollView(onOffsetChange: { _ in }) {
            RoundedButton(.primary, title: "Continue")
                .navigationLink(to: Text("Next"), style: .zoom(id: 1))
                .fitForLargeScreen()
                .readFrame { _ in }
                .errorEffect($failed)
                .padding(insets)
        }
    }
}
