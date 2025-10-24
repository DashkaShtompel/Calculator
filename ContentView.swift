//
//  ContentView.swift
//  Calculator
//
//  Created by Mac on 24.10.25.
//

import SwiftUI


struct ContentView: View {
    @StateObject private var calculatorModel = CalculatorModel()

    var body: some View {
        VStack(spacing: 20) {
            HeaderView()
            Spacer()
            NumberInputView(title: "Первое число:", text: $calculatorModel.firstNum)
            Picker("Операция", selection: $calculatorModel.selectedOperation) {
                Text("+").tag(CalculatorModel.Operation?.some(.addition))
                Text("-").tag(CalculatorModel.Operation?.some(.substraction))
            }
            .pickerStyle(.segmented)
            
            NumberInputView(title: "Второе число:", text: $calculatorModel.secondNum)
            
            Button(action: {
                calculatorModel.runCalculation()
            }) {
                Text("Вычислить")
                    .font(.title2)
                    //.fontWeight(.semibold)
                    .foregroundColor(Color(hex: "000000"))
                    .frame(maxWidth: .infinity, minHeight: 50)
                    .background(Color(hex: "CFD8F6"))
                    .cornerRadius(10)
            }
            .padding(.vertical)
            
            ResultView(result: calculatorModel.resString)
            
            Button(action: {
                calculatorModel.clearAll()
            }) {
                Text("Очистить")
                    .font(.title2)
                    .foregroundColor(Color(hex:"CA53A9"))
            }
            Spacer()
        }
        .padding(.horizontal, 30)
    }
    
}

struct HeaderView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Штомпель Дарья Романовна")
                .font(.headline)
            Text("4 курс, 4 группа, 2025")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/, alignment: .leading)
        .padding(.bottom, 20)
    }
}

struct NumberInputView: View {
    let title: String
    @Binding var text: String
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
            TextField("Введите число...", text: $text)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.decimalPad)
        }
    }
}

struct ResultView: View {
    let result: String
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Результат:")
                .font(.headline)
            Text(result)
                .font(.title2)
                .fontWeight(.medium)
                .foregroundColor(Color(hex:"7493E3"))
                .frame(maxWidth: /*@START_MENU_TOKEN@*/.infinity/*@END_MENU_TOKEN@*/, minHeight: 60)
                .background(RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.gray, lineWidth: 1))
            
        }
    }
}


#Preview {
    ContentView()
}
