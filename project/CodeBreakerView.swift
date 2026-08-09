//
//  CodeBreakerView.swift
//  project
//
//  Created by Arseniy on 03.08.2026.
//

import SwiftUI

struct CodeBreakerView: View {
    @State var game = CodeBreaker(pegChoices: [.brown, .yellow, .orange, .black])
    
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
                RoundedRectangle(cornerRadius: 10)
                    .overlay {
                        if code.pegs[index] == Code.missingPeg {
                            RoundedRectangle(cornerRadius: 10)
                                .strokeBorder(Color.gray)
                        }
                    }
                    .contentShape(Rectangle())
                    .aspectRatio(1, contentMode: .fit)
                    .foregroundStyle(code.pegs[index])
                    .onTapGesture {
                        if code.kind == .guess {
                            game.changeGuessPeg(at: index)
                        }
                    }
            }
            Rectangle().foregroundStyle(Color.clear)
                .aspectRatio(1, contentMode: .fit)
                .overlay {
                    if let matches = code.matches {
                        MatchMarkers(matches: matches)
                    } else {
                        if code.kind == .guess {
                            guessButton
                        }
                    }
                }
        }

    }
}



#Preview {
    CodeBreakerView()
}

//extension Color {
//    init?(named name: String) {
//        switch name.lowercased() {
//        case "red": self = .red
//        case "green": self = .green
//        case "blue": self = .blue
//        case "yellow": self = .yellow
//        case "orange": self = .orange
//        case "purple": self = .purple
//        case "pink": self = .pink
//        case "gray", "grey": self = .gray
//        case "black": self = .black
//        case "white": self = .white
//        default: return nil
//        }
//    }
//
//    var name: String? {
//        switch self {
//        case .red: return "red"
//        case .green: return "green"
//        case .blue: return "blue"
//        case .yellow: return "yellow"
//        case .orange: return "orange"
//        case .purple: return "purple"
//        case .pink: return "pink"
//        case .gray: return "gray"
//        case .black: return "black"
//        case .white: return "white"
//        default: return nil
//        }
//    }
//}
