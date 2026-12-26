import XCTest

final class GameTests: AppTestCase {
    func testFairMatch() throws {
        open(expecting: "First to 5 wins")
        choose("Fair")
        for (index, move) in ["Rock", "Paper", "Scissors", "Rock"].enumerated() {
            tap(move)
            expect("You played \(move.lowercased())")
            if index == 3 { try screenshot("round") }
        }
        finish(with: "Paper")
        expect("won the match")
        tap("New match")
        expect("First to 5 wins")
    }

    func testTheLearningOpponentBeatsAHabit() throws {
        open(expecting: "First to 5 wins")
        choose("Learns your habits")
        finish(with: "Rock")
        expect("The computer won the match")
        try screenshot("match")
    }

    private func choose(_ opponent: String) {
        tap("Opponent")
        tap(opponent)
        expect("First to 5 wins")
    }

    /// Plays the same move until the match is over. Draws can make it long.
    private func finish(with move: String) {
        for _ in 1...60 where !app.buttons["New match"].exists {
            tap(move)
        }
    }
}
