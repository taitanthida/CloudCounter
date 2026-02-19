//
//  CounterModel.swift
//  CloudCounter
//
//  Created by Phattarathida Sumhiran on 19/2/2569 BE.
//

import Foundation
import Combine

final class CounterModel: ObservableObject {

    @Published private(set) var value: Int = 0

    func add(_ amount: Int) {
        value = min(max(value + amount, -100), 100)
    }

    func reset() {
        value = 0
    }
    
    func moodText() -> String {
        if value > 0 {
            return "Happy 😊💗"
        } else if value < 0 {
            return "Sad 😢🥀"
        } else {
            return "Neutral 😐"
        }
    }
}
