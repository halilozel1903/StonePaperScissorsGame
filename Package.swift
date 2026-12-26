// swift-tools-version: 6.0
import PackageDescription

// The app is RockPaperScissors.xcodeproj. This package holds only its rules, so `swift test` runs without a simulator.
let package = Package(
    name: "RockPaperScissors",
    platforms: [.iOS(.v17), .macOS(.v14)],
    targets: [
        .target(name: "Game", path: "RockPaperScissors/Game"),
        .testTarget(name: "GameTests", dependencies: ["Game"]),
    ]
)
