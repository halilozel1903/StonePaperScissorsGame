enum Move: String, CaseIterable, Codable {
    case rock, paper, scissors

    /// The move that wins against this one.
    var winner: Move {
        switch self {
        case .rock: .paper
        case .paper: .scissors
        case .scissors: .rock
        }
    }
}

enum Outcome {
    case win, loss, draw
}

struct Round: Equatable {
    let player: Move
    let computer: Move

    /// The outcome for the player.
    var outcome: Outcome {
        if player == computer { return .draw }
        return player == computer.winner ? .win : .loss
    }
}
