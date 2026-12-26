/// How the computer chooses its move.
enum Opponent: String, CaseIterable {
    /// Every move has the same chance.
    case fair
    /// Looks for habits in the moves of the player.
    case learning

    /// `moves` are the earlier moves of the player. The computer never sees the current one.
    func move(after moves: [Move], using generator: inout some RandomNumberGenerator) -> Move {
        if self == .learning, let next = Self.prediction(after: moves) {
            return next.winner
        }
        return Move.allCases.randomElement(using: &generator)!
    }

    /// The move that followed most often on the last move of the player, or nil when there is no favorite yet.
    static func prediction(after moves: [Move]) -> Move? {
        guard let last = moves.last else { return nil }
        var counts: [Move: Int] = [:]
        for (move, next) in zip(moves, moves.dropFirst()) where move == last {
            counts[next, default: 0] += 1
        }
        let best = counts.values.max() ?? 0
        let favorites = counts.filter { $0.value == best }
        return favorites.count == 1 ? favorites.first?.key : nil
    }
}
