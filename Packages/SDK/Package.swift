// swift-tools-version: 6.0
// SDK 包：C++ 内核 + Swift 封装（≈ Kino 的 core/flux）

import PackageDescription

let package = Package(
    name: "SDK",
    platforms: [
        .iOS(.v17),
        .macOS(.v14),   // 方便在 Mac 上直接 `swift build` / `swift test`
    ],
    products: [
        // 对 App 暴露的只有 Swift 封装层，C++ 细节不外泄
        .library(name: "CounterKit", targets: ["CounterKit"]),
    ],
    targets: [
        // C++ target ≈ flux/src/main/cpp
        // 公开头文件放在 include/ 下，SPM 会自动生成 module map
        .target(
            name: "CounterCore"
        ),

        // Swift target ≈ flux/src/main/kotlin（但不需要 JNI）
        .target(
            name: "CounterKit",
            dependencies: ["CounterCore"],
            swiftSettings: [
                .interoperabilityMode(.Cxx),   // 开启 Swift ↔ C++ 直接互调
            ]
        ),
    ],
    cxxLanguageStandard: .gnucxx20   // 与 App 工程的 CLANG_CXX_LANGUAGE_STANDARD 保持一致
)
