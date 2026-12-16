// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "StudyDemo",
    targets: [
        .target(name: "DemoCore"),
        .executableTarget(name: "DemoCLI", dependencies: ["DemoCore"]),
    ]
)
