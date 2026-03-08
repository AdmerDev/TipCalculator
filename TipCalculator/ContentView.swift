//
//  ContentView.swift
//  TipCalculator
//
//  Created by Scott Krantz on 3/7/26.
//

import SwiftUI

struct ContentView: View {
    @State private var amount: Double?
    @State private var selectedPercentage = "10%"
    @FocusState private var amountIsFocused: Bool
    
    let tipPercentages = ["5%", "10%", "15%", "20%", "25%"]
    
    var body: some View {
        NavigationStack {
            VStack {
                Form {
                    Section("Enter Amount") {
                        VStack {
                            HStack {
                                TextField("Enter Amount", value: $amount, format: .number)
                                    .focused($amountIsFocused)
                                    .keyboardType(.decimalPad)
                            }
                        }
                        .padding()
                    }
                    
                    VStack {
                        Text("Amount: \(amount ?? 0.00, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))")
                    }
                    .padding()
                    
                    Section("Tip Percentage") {
                        Picker("Tip Percentage", selection: $selectedPercentage) {
                            ForEach(tipPercentages, id: \.self) {
                                Text($0)
                            }
                        }
                        .pickerStyle(.palette)
                    }
                    
                    VStack {
                        Image(systemName: "globe")
                            .imageScale(.large)
                            .foregroundStyle(.tint)
                        Text("Hello, world!")
                    }
                    .padding()
                }
            }
            .navigationTitle("Tip Calculator")
            .toolbar {
                if amountIsFocused {
                    Button {
                        amountIsFocused = false
                    } label: {
                        Text("Done")
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
