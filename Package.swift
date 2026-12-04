// swift-tools-version:5.9
import PackageDescription

// Manifest of the released moonproof Swift package. The release
// workflow (.github/workflows/publish-ffi.yml) fills in the
// xcframework URL and checksum and commits this, with the generated
// Sources/Moonproof/Moonproof.swift, to the package repository.

let package = Package(
    name: "Moonproof",
    platforms: [.macOS(.v13)],
    products: [
        .library(name: "Moonproof", targets: ["Moonproof"]),
    ],
    targets: [
        .binaryTarget(
            name: "moonproofFFI",
            url: "https://github.com/salamaashoush/moonproof/releases/download/v0.2.2/moonproofFFI.xcframework.zip",
            checksum: "002dd938f94ac4a6b660ccb23be8a8f33aa72a0652e2fe31ce01fffbd3de0d31"
        ),
        .target(
            name: "Moonproof",
            dependencies: ["moonproofFFI"],
            path: "Sources/Moonproof",
            // The xcframework holds a static library, so the system
            // libraries the Rust standard library and its dependencies
            // link against have to be named by the consumer's link.
            linkerSettings: [
                .linkedFramework("CoreFoundation"),
                .linkedFramework("Security"),
                .linkedFramework("SystemConfiguration"),
                .linkedLibrary("iconv"),
            ]
        ),
    ]
)
