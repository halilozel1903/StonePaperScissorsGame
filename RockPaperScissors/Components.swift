import SwiftUI

extension Move {
    var hand: String {
        switch self {
        case .rock: "✊"
        case .paper: "✋"
        case .scissors: "✌️"
        }
    }

    var name: LocalizedStringKey {
        switch self {
        case .rock: "Rock"
        case .paper: "Paper"
        case .scissors: "Scissors"
        }
    }
}

/// The points of both sides, with a dot for each one.
struct ScoreView: View {
    let match: Match

    var body: some View {
        HStack {
            side("You", points: match.playerPoints, color: .green)
            Spacer()
            side("Computer", points: match.computerPoints, color: .orange)
        }
        .padding()
        .background(.background, in: .rect(cornerRadius: 20))
    }

    private func side(_ name: LocalizedStringKey, points: Int, color: Color) -> some View {
        VStack(spacing: 8) {
            Text(name).font(.subheadline).foregroundStyle(.secondary)
            Text(points, format: .number)
                .font(.system(.largeTitle, design: .rounded, weight: .bold))
                .contentTransition(.numericText())
            HStack(spacing: 4) {
                ForEach(0..<Match.pointsToWin, id: \.self) { index in
                    Circle()
                        .fill(index < points ? AnyShapeStyle(color) : AnyShapeStyle(.quaternary))
                        .frame(width: 10, height: 10)
                }
            }
        }
        .frame(minWidth: 100)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(name)
        .accessibilityValue("\(points)")
    }
}

/// The two hands of the last round.
struct ArenaView: View {
    let round: Round?

    var body: some View {
        HStack(spacing: 16) {
            hand(round?.player, wins: round?.outcome == .win)
            Text("vs").font(.headline).foregroundStyle(.secondary)
            hand(round?.computer, wins: round?.outcome == .loss)
                .scaleEffect(x: -1)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(
            round.map { "You played \($0.player.rawValue), the computer played \($0.computer.rawValue)" }
                ?? "No round yet"
        )
    }

    private func hand(_ move: Move?, wins: Bool) -> some View {
        Text(move?.hand ?? "❔")
            .font(.system(size: 72))
            .frame(width: 130, height: 130)
            .background(wins ? AnyShapeStyle(.green.opacity(0.3)) : AnyShapeStyle(.background), in: .circle)
            .scaleEffect(wins ? 1.1 : 1)
    }
}

struct MoveButton: View {
    let move: Move
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 6) {
                Text(move.hand).font(.system(size: 40))
                Text(move.name).font(.subheadline.bold())
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.background, in: .rect(cornerRadius: 20))
        }
        .buttonStyle(.plain)
        .accessibilityLabel(move.name)
    }
}
