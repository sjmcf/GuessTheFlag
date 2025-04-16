//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Sam Mcfarland on 4/15/25.
//

import SwiftUI

struct FlagImage: View {
    var countryName: String
    var body: some View {
        Image(countryName)
            .clipShape(.capsule)
            .shadow(radius: 5)
    }
}

struct TitleFont: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.largeTitle.bold())
            .foregroundStyle(.white)
    }
}

extension View {
    func titleStyle() -> some View {
        modifier(TitleFont())
    }
}

struct ContentView: View {
    @State private var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    @State private var correctAnswer = Int.random(in: 0...2)
    
    @State private var showingScore = false
    @State private var scoreTitle = ""
    @State private var score = 0
    @State private var gameOver = false
    
    let labels = [
        "Estonia" : "Flag with three horizontal stripes. Top is blue, middle is black, bottom is white",
        "France" : "Flag with three vertical stripes. Left stripe blue, middle stripe red, right stripe white",
        "Germany" : "Flag with three horizontal stripes. Top is red, middle is black, bottom is gold",
        "Ireland" : "Flag with three vertical stripes. Left stripe is green, middle is white, right is orange.",
        "Italy" : "Flag with three vertical stripes. Left is green, middle is white, right is red.",
        "Nigeria" : "Flag with three vertical stripes. Left is green, middle is white, right is green.",
        "Poland" : "Flag with two horizontal stripes, top is white, bottom is red.",
        "Spain" : "Flag with three horizontal stripes. Top is thin red, middle is thick gold, bottom is thin red.",
        "UK" : "Flag with overlapping red and white crosses, both straight and diagonally, on a blue background.",
        "Ukraine" : "Flag with two horizontal stripes, top is blue, bottom is yellow.",
        "US" : "Flag with many red and white stripes, with white stars on a blue background in the top left corner."
    ]
    
    var body: some View {
        ZStack {
            RadialGradient(stops: [
                .init(color: Color(red: 0.1, green: 0.2, blue: 0.45), location: 0.3),
                .init(color: Color(red: 0.76, green: 0.15, blue: 0.26), location: 0.3)
            ], center: .top, startRadius: 200, endRadius: 700)
                .ignoresSafeArea()
            VStack {
                Spacer()
                Text("Guess the Flag")
                    .titleStyle()
                VStack(spacing: 15) {
                    VStack {
                        Text("Tap the flag of")
                            .foregroundStyle(.secondary)
                            .font(.subheadline.weight(.heavy))
                        Text(countries[correctAnswer])
                            .font(.largeTitle.weight(.semibold))
                    }
                    
                    ForEach(0..<3) { number in
                        Button {
                            flagTapped(number)
                        } label: {
                            FlagImage(countryName: countries[number])
                        }
                        .accessibilityLabel(labels[countries[number], default: "Unknown Flag"])
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(.thinMaterial)
                .clipShape(.rect(cornerRadius: 20))
                
                Spacer()
                Spacer()
                
                Text("Score: \(score)")
                    .foregroundStyle(.white)
                    .font(.title.bold())
                
                Spacer()
            }
            .padding()
        }
        .alert(scoreTitle, isPresented: $showingScore) {
            Button("Continue", action: askQuestion)
        } message: {
            Text("Your score is \(score)")
        }
        .alert("You Win!", isPresented: $gameOver) {
            Button("New Game", action: reset)
        }
    }
    
    func flagTapped(_ number: Int) {
        if number == correctAnswer {
            scoreTitle = "Correct"
            score += 1
        } else {
            scoreTitle = "Wrong"
        }
        showingScore = true
    }
    
    func askQuestion() {
        if score == 8 {
            gameOver = true
        }
        countries.shuffle()
        correctAnswer = Int.random(in: 0...2)
    }
    
    func reset() {
        score = 0
    }
}

#Preview {
    ContentView()
}
