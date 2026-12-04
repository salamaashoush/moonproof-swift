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
            url: "https://github.com/salamaashoush/moonproof/releases/download/v0.2.1/moonproofFFI.xcframework.zip",
            checksum: "3907f70a7baa7ed85c76df3b60351b89db8350e0c9bad8232a9c222f8c578195"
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
