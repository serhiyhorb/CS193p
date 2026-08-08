//
//  CodeBreakerView.swift
//  project
//
//  Created by Arseniy on 03.08.2026.
//

import SwiftUI

struct CodeBreakerView: View {
    @State var game = CodeBreaker(pegChoices: ["😀", "😎", "🥳", "🎃"])
    
    var body: some View {
        VStack {
            view(for: game.masterCode)
            ScrollView {
                view(for: game.guess)
                ForEach(game.attempts.indices.reversed(), id: \.self) { index in
                    view(for: game.attempts[index])
                }
            }
        }
        .padding()
    }
    
    var guessButton: some View {
        Button("Guess") {
            withAnimation {
                game.attemptGuess()
            }
        }
        .font(.system(size: 80))
        .minimumScaleFactor(0.1)
    }
    
    func view(for code: Code) -> some View {
        HStack {
            ForEach(code.pegs.indices, id: \.self) { index in
                PegView(peg: code.pegs[index])
                    .aspectRatio(1, contentMode: .fit)
                    .contentShape(Rectangle())
                    .onTapGesture {
                        if code.kind == .guess {
                            game.changeGuessPeg(at: index)
                        }
                    }
            }
            MatchMarkers(matches: code.matches)
                .overlay {
                    if code.kind == .guess {
                        guessButton
                    }
                }
        }

    }
}

struct PegView: View {
    let peg: Peg
    
    var body: some View {
        if let color = Color(named: peg) {
            RoundedRectangle(cornerRadius: 10)
                .foregroundStyle(color)
        } else if peg == Code.missing {
            RoundedRectangle(cornerRadius: 10)
                .strokeBorder(Color.gray)
        } else {
            Text(peg)
                .font(.largeTitle)
                .minimumScaleFactor(0.1)
        }
    }
}

extension Color {
    init?(named name: String) {
        switch name.lowercased() {
        case "red": self = .red
        case "green": self = .green
        case "blue": self = .blue
        case "yellow": self = .yellow
        case "orange": self = .orange
        case "purple": self = .purple
        case "pink": self = .pink
        case "gray", "grey": self = .gray
        case "black": self = .black
        case "white": self = .white
        default: return nil
        }
    }

    var name: String? {
        switch self {
        case .red: return "red"
        case .green: return "green"
        case .blue: return "blue"
        case .yellow: return "yellow"
        case .orange: return "orange"
        case .purple: return "purple"
        case .pink: return "pink"
        case .gray: return "gray"
        case .black: return "black"
        case .white: return "white"
        default: return nil
        }
    }
}

#Preview {
    CodeBreakerView()
}

