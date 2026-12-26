import SwiftUI

struct GameView: View {
    @State private var match = Match()
    @AppStorage("opponent") private var opponent = Opponent.fair
    @AppStorage("bestStreak") private var bestStreak = 0
    @AppStorage("matchesWon") private var matchesWon = 0

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                ScoreView(match: match)
                Spacer(minLength: 0)
                ArenaView(round: match.rounds.last)
                Text(message)
                    .font(.title2.bold())
                    .multilineTextAlignment(.center)
                    .accessibilityIdentifier("message")
                Spacer(minLength: 0)
                controls
                Text("Streak \(match.streak) · Best \(bestStreak) · Matches won \(matchesWon)")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
            .padding()
            .frame(maxWidth: 520)
            .frame(maxWidth: .infinity)
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Rock Paper Scissors")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                Menu("Opponent", systemImage: "brain") {
                    Picker("Opponent", selection: $opponent) {
                        Text("Fair").tag(Opponent.fair)
                        Text("Learns your habits").tag(Opponent.learning)
                    }
                }
            }
            .onChange(of: opponent) { match = Match() }
            .sensoryFeedback(trigger: match.rounds.count) {
                switch match.rounds.last?.outcome {
                case .win: .success
                case .loss: .error
                case .draw: .selection
                case nil: nil
                }
            }
        }
    }

    @ViewBuilder private var controls: some View {
        if match.isOver {
            Button("New match") {
                withAnimation { match = Match() }
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .frame(height: 96)
        } else {
            HStack(spacing: 12) {
                ForEach(Move.allCases, id: \.self) { move in
                    MoveButton(move: move) { play(move) }
                }
            }
            .frame(height: 96)
        }
    }

    private var message: String {
        if match.isOver { return match.isWon ? "You won the match!" : "The computer won the match" }
        return switch match.rounds.last?.outcome {
        case .win: "You win this round"
        case .loss: "The computer wins this round"
        case .draw: "It's a draw"
        case nil: "First to \(Match.pointsToWin) wins"
        }
    }

    private func play(_ move: Move) {
        withAnimation(.bouncy) { match.play(move, against: opponent) }
        bestStreak = max(bestStreak, match.streak)
        if match.isWon { matchesWon += 1 }
    }
}

#Preview {
    GameView()
}
