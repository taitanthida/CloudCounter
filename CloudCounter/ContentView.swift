//
//  ContentView.swift
//  CloudCounter
//
//  Created by Phattarathida Sumhiran on 19/2/2569 BE.
//

import SwiftUI

struct ContentView: View {
    
    @StateObject private var model = CounterModel()
    
    var body: some View {
        
        ZStack {
            // Background
            LinearGradient(
                gradient: Gradient(colors: [.purple.opacity(0.2), .blue.opacity(0.2)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            .overlay(
                ZStack {
                    // Background detail
                    Circle()
                        .fill(Color.white.opacity(0.6))
                        .frame(width: 300, height: 300)
                        .blur(radius: 40)
                        .offset(x: -120, y: -250)
                    Circle()
                        .fill(Color.white.opacity(0.6))
                        .frame(width: 250, height: 250)
                        .blur(radius: 40)
                        .offset(x: 150, y: 300)
                }
            )
            // Card
            VStack(spacing: 16) {
                Text("Rate your day ✨")
                    .font(.title)
                    .bold()
                // Counter Number
                Text("\(model.value)")
                    .font(.system(size: 64, weight: .bold, design: .rounded))
                    .contentTransition(.numericText())
                    .animation(.spring(), value: model.value)
                // Mood Text
                Text(model.moodText())
                    .font(.headline)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(
                        model.value > 0 ? Color.green.opacity(0.25) :
                            model.value < 0 ? Color.red.opacity(0.25) :
                            Color.gray.opacity(0.25)
                    )
                    .animation(.easeInOut(duration: 0.3), value: model.value)
                    .cornerRadius(20)
                // Buttons Row
                HStack(spacing: 12) {
                    Button("-10") {
                        model.add(-10)
                    }
                    .disabled(model.value <= -100)
                    Button("-1") {
                        model.add(-1)
                    }
                    .disabled(model.value <= -100)
                    Button("+1") {
                        model.add(1)
                    }
                    .disabled(model.value >= 100)
                    Button("+10") {
                        model.add(10)
                    }
                    .disabled(model.value >= 100)
                }
                .buttonStyle(.bordered)
                // Reset
                Button("Reset") {
                    model.reset()
                }
                .buttonStyle(.bordered)
                // Limit Masssages
                if model.value == 100 {
                    Text("MAX Happiness 🎉")
                        .foregroundColor(.green)
                        .bold()
                        .transition(.scale)
                }
                if model.value == -100 {
                    Text("MIN Mood 😵")
                        .foregroundColor(.red)
                        .bold()
                        .transition(.scale)
                }
            }
            .padding()
            .frame(maxWidth: 300)
            .background(.ultraThinMaterial)
            .cornerRadius(30)
            .shadow(radius: 15)
            .padding()
        }
    }
}
