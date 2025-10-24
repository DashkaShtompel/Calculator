//
//  CalculatorModel.swift
//  Calculator
//
//  Created by Mac on 24.10.25.
//

import Foundation

class CalculatorModel: ObservableObject {
    @Published var firstNum: String = ""
    @Published var secondNum: String = ""
    @Published var resString: String = ""
    @Published var selectedOperation: Operation? = nil
    
    enum Operation {
        case addition
        case substraction
    }
    
    private let numFormatter: NumberFormatter = {
        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.groupingSeparator = " "
        formatter.decimalSeparator = "."
        formatter.maximumFractionDigits = 10 //в задании в диапазоне чисел были указаны числа с 6 цифрами после запятой, но в примерах расчета были числа с большим количеством цифр после запятой, поэтому поставила 10
        formatter.minimumFractionDigits = 0
        formatter.usesGroupingSeparator = true
        formatter.exponentSymbol = ""
        return formatter
    } ()
    
    private let minValue = Decimal(-1000000000000)
    private let maxValue = Decimal(1000000000000)
    
    func runCalculation() {
        let normFirstNum = firstNum.replacingOccurrences(of: ",", with: ".")
        let normSecondNum = secondNum.replacingOccurrences(of: ",", with: ".")
        
        guard let num1 = Decimal(string: normFirstNum),
                let num2 = Decimal(string: normSecondNum)
        else {
            resString = "Проверьте введенные данные"
            return
        }
        
        guard num1>=minValue && num1<=maxValue else {
            resString = "Первое число вне диапазона"
            return
        }
        guard num2>=minValue && num2<=maxValue else {
            resString = "Второе число вне диапазона"
            return
        }
        
        let resultFinal: Decimal
        
        switch selectedOperation {
        case .addition:
            resultFinal = num1 + num2
        case .substraction:
            resultFinal = num1 - num2
        case nil:
            resString = "Операция не выбрана"
            return
        }
        
        guard resultFinal>=minValue && resultFinal<=maxValue else {
            resString = "Переполнение"
            return
        }
        
        if let formattedRes = numFormatter.string(from: NSDecimalNumber(decimal: resultFinal)) {
            resString = formattedRes
        } else {
            resString = "Ошибка форматирования"
        }
        
    }
    func clearAll() {
        firstNum = ""
        secondNum = ""
        resString = ""
        selectedOperation = nil
    }
}
