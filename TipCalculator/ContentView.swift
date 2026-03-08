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
    @State private var tipAmount = 0.00
    @State private var totalOnBill = 0.00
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
                        HStack {
                            Text("Tip Amount:")
                            Spacer()
                            Text("\(tipAmount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))")
                        }
                        
                        HStack {
                            Text("Total Bill Amount:")
                            Spacer()
                            Text("\(totalOnBill, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))")
                        }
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
    
    func calculateTip() {
        if selectedPercentage == "5%" {
            tipAmount = (amount ?? 0.00) * 0.05
        } else if selectedPercentage == "10%" {
            tipAmount = (amount ?? 0.00) * 0.1
        } else if selectedPercentage == "15%" {
            tipAmount = (amount ?? 0.00) * 0.15
        } else if selectedPercentage == "20%" {
            tipAmount = (amount ?? 0.00) * 0.2
        } else {
            tipAmount = (amount ?? 0.00) * 0.25
        }
        
        totalOnBill = (amount ?? 0.00) + tipAmount
    }
}

#Preview {
    ContentView()
}
