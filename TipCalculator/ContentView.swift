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
    @State private var selectedPercentageSlider = 10.00
    @State private var showPicker = true
    @FocusState private var amountIsFocused: Bool
    
    let tipPercentages = ["5%", "10%", "15%", "20%", "25%"]
    
    var tipAmount: Double {
        let selectPercentage = selectedPercentage
        var amountOfTip = 0.00
        let amountOfBill = (amount ?? 0.00)
        
        if showPicker {
            if selectPercentage == "5%" {
                amountOfTip = amountOfBill * 0.05
            } else if selectPercentage == "10%" {
                amountOfTip = amountOfBill * 0.1
            } else if selectPercentage == "15%" {
                amountOfTip = amountOfBill * 0.15
            } else if selectPercentage == "20%" {
                amountOfTip = amountOfBill * 0.2
            } else {
                amountOfTip = amountOfBill * 0.25
            }
        } else {
            amountOfTip = amountOfBill * (selectedPercentageSlider / 100)
        }
        
        return amountOfTip
    }
    
    var totalOnBill: Double {
        let amountOfTip = tipAmount
        let amountOfBill = (amount ?? 0.00)
        
        return amountOfBill + amountOfTip
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                Form {
                    Section("Amount") {
                        VStack {
                            HStack {
                                TextField("Enter Amount", value: $amount, format: .number)
                                    .focused($amountIsFocused)
                                    .keyboardType(.decimalPad)
                            }
                        }
                        .padding()
                    }
                    
                    Section("Tip Percentage") {
                        if showPicker {
                            Picker("Tip Percentage", selection: $selectedPercentage) {
                                ForEach(tipPercentages, id: \.self) {
                                    Text($0)
                                }
                            }
                            .pickerStyle(.palette)
                        } else {
                            Slider(value: $selectedPercentageSlider, in: 1...100, step: 1)
                                .listRowSeparator(.hidden)
                            
                            Text("\(Int(selectedPercentageSlider))%")
                        }
                    }
                    
                    VStack {
                        HStack {
                            Text("Tip Amount:")
                            Spacer()
                            Text("\(tipAmount, format: .currency(code: Locale.current.currency?.identifier ?? "USD"))")
                        }
                        .padding(.bottom)
                        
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
                } else if showPicker {
                    Button("Show Slider", systemImage: "slider.horizontal.below.rectangle") {
                        showPicker = false
                    }
                } else {
                    Button("Show Picker", systemImage: "list.bullet") {
                        showPicker = true
                    }
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
