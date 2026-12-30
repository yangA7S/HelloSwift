//
//  ContentView.swift
//  HelloSwift
//
//  Created by studio on 2026/12/30.
//

import SwiftUI
import CounterKit

struct ContentView: View {
    /// 计数变量在 C++ 层，这里只持有 Swift 封装对象
    @State private var counter = NativeCounter()

    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            HStack {
                Text(String(format: "Click Time: %02d", counter.count))
                    .monospacedDigit()
                Button("Click") {
                    counter.increment()   // Swift → C++
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
