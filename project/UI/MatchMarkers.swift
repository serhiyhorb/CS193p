//
//  MatchMarkers.swift
//  project
//
//  Created by Arseniy on 04.08.2026.
//

import SwiftUI

struct MatchMarkers: View {
    //MARK: Data In
    let matches: [Match]
    
    //MARK: - Body
    
    var body: some View {
        if !matches.isEmpty {
            HStack {
                VStack {
                    matchMarker(peg: 0)
                    matchMarker(peg: 1)
                }
                VStack {
                    matchMarker(peg: 2)
                    matchMarker(peg: 3)
                }
                
            }
        }
    }
        
    
    
    func matchMarker(peg: Int) -> some View {
        
        let exactCount = matches.count { $0 == .exact }
        let foundCount = matches.count { $0 != .nomatch }
        return Circle()
            .fill(exactCount > peg ? Color.primary : Color.clear)
            .strokeBorder(foundCount > peg ? Color.primary : Color.clear, lineWidth: 2)
            .aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    MatchMarkers(matches: [.exact, .inexact, .nomatch])
}
