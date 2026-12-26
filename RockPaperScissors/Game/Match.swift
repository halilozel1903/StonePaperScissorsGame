/// A match against the computer. The first side with five points wins.
struct Match {
    static let pointsToWin = 5

    private(set) var rounds: [Round] = []

    var playerPoints: Int { rounds.count { $0.outcome == .win } }
    var computerPoints: Int { rounds.count { $0.outcome == .loss } }
    var isOver: Bool { max(playerPoints, computerPoints) == Self.pointsToWin }
    var isWon: Bool { playerPoints == Self.pointsToWin }

    /// Wins in a row up to now. A draw doesn't end a streak.
    var streak: Int {
        rounds.reversed().prefix { $0.outcome != .loss }.count { $0.outcome == .win }
    }

    /// Plays one round. Does nothing when the match is over.
    mutating func play(_ move: Move, against opponent: Opponent, using generator: inout some RandomNumberGenerator) {
        guard !isOver else { return }
        let computer = opponent.move(after: rounds.map(\.player), using: &generator)
        rounds.append(Round(player: move, computer: computer))
    }

    mutating func play(_ move: Move, against opponent: Opponent) {
        var generator = SystemRandomNumberGenerator()
        play(move, against: opponent, using: &generator)
    }
}
