import Testing
@testable import Game

/// Gives the same moves in every run.
struct SeededGenerator: RandomNumberGenerator {
    var state: UInt64

    mutating func next() -> UInt64 {
        state = state &* 6_364_136_223_846_793_005 &+ 1_442_695_040_888_963_407
        return state ^ (state >> 31)
    }
}

@Suite struct RoundTests {
    @Test(arguments: [(Move.rock, Move.scissors), (.paper, .rock), (.scissors, .paper)])
    func `each move beats one other move`(winner: Move, loser: Move) {
        #expect(Round(player: winner, computer: loser).outcome == .win)
        #expect(Round(player: loser, computer: winner).outcome == .loss)
        #expect(Round(player: winner, computer: winner).outcome == .draw)
    }
}

@Suite struct OpponentTests {
    @Test func `a fair opponent plays every move about as often`() {
        var generator = SeededGenerator(state: 1)
        let moves = (0..<3000).map { _ in Opponent.fair.move(after: [.rock, .rock, .rock], using: &generator) }
        for move in Move.allCases {
            #expect((900...1100).contains(moves.count { $0 == move }))
        }
    }

    @Test func `a learning opponent beats a player who repeats a move`() {
        var generator = SeededGenerator(state: 1)
        #expect(Opponent.learning.move(after: [.rock, .rock], using: &generator) == .paper)
    }

    @Test func `the prediction looks at what followed the last move`() {
        #expect(Opponent.prediction(after: [.rock, .paper, .rock, .paper, .rock]) == .paper)
        #expect(Opponent.prediction(after: [.rock, .paper, .rock, .scissors, .rock]) == nil)
        #expect(Opponent.prediction(after: [.rock]) == nil)
        #expect(Opponent.prediction(after: []) == nil)
    }
}

@Suite struct MatchTests {
    @Test func `the first side with five points wins and the match stops`() {
        var generator = SeededGenerator(state: 7)
        var match = Match()
        for _ in 0..<200 { match.play(.rock, against: .fair, using: &generator) }
        #expect(match.isOver)
        #expect(max(match.playerPoints, match.computerPoints) == Match.pointsToWin)
        #expect(match.isWon == (match.playerPoints == Match.pointsToWin))
        #expect(match.rounds.last?.outcome != .draw)
    }

    @Test func `a learning opponent wins against rock only`() {
        var generator = SeededGenerator(state: 7)
        var match = Match()
        while !match.isOver { match.play(.rock, against: .learning, using: &generator) }
        #expect(!match.isWon)
    }

    @Test func `a loss ends a streak and a draw does not`() {
        var match = Match()
        var expected = 0
        var generator = SeededGenerator(state: 3)
        while !match.isOver {
            match.play(.paper, against: .fair, using: &generator)
            switch match.rounds.last!.outcome {
            case .win: expected += 1
            case .loss: expected = 0
            case .draw: break
            }
            #expect(match.streak == expected)
        }
    }
}
