# Rock Paper Scissors

[![CI](https://github.com/halilozel1903/StonePaperScissorsGame/actions/workflows/ci.yml/badge.svg)](https://github.com/halilozel1903/StonePaperScissorsGame/actions/workflows/ci.yml)
![Swift 6](https://img.shields.io/badge/Swift-6-F05138?logo=swift&logoColor=white)
![SwiftUI](https://img.shields.io/badge/UI-SwiftUI-0A84FF)
![iOS 17+](https://img.shields.io/badge/iOS-17%2B-000000?logo=apple&logoColor=white)
[![License: MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)

Rock paper scissors against the computer, for iPhone and iPad. The first side with five points wins the match.

| A round | Against the opponent that learns |
| :---: | :---: |
| <img src="docs/screenshots/round.png" width="220" alt="A round"> | <img src="docs/screenshots/match.png" width="220" alt="Against the opponent that learns"> |

## Features

- Two opponents: a fair one that picks at random, and one that **learns your habits** and uses them against you.
- Score, current streak, best streak and matches won. The records stay when you close the app.
- Haptic feedback, dark mode, Dynamic Type and VoiceOver.

## The opponent that learns

It never looks at your current move. It only remembers what you played earlier in the match, and asks: after the move you just made, what did you usually play next? Then it plays the move that beats that. Always playing rock, or going around in a circle, loses quickly. The way to beat it is to have no habit at all.

The whole idea is about 15 lines in [`Opponent.swift`](RockPaperScissors/Game/Opponent.swift).

## Run it

Open `RockPaperScissors.xcodeproj` in Xcode 16 or later, choose a simulator and press Run.

## How it is built

| Part | What is in it |
|---|---|
| [`RockPaperScissors/Game`](RockPaperScissors/Game) | The rules in plain Swift: moves, rounds, the match and the opponent |
| [`RockPaperScissors`](RockPaperScissors) | The SwiftUI views |
| [`Tests`](Tests/GameTests/GameTests.swift) | Tests of the rules |
| [`.github/ui-tests`](.github/ui-tests/Tests) | Tests that play whole matches in the simulator |

The rules don't import SwiftUI, so their tests take a second and also run on Linux:

```bash
swift test
```

## Contributing

Issues and pull requests are welcome.

If this project helps you, you can [buy me a coffee](https://www.buymeacoffee.com/halilozel1903).

## License

The code is available under the [MIT License](LICENSE).
