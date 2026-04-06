import SwiftUI

struct ContentView: View {
    
    @State var display = "0"
    @State var firstNumber: Int = 0
    @State var currentOperation: String = ""
    
    let buttons = [
        ["7", "8", "9", "+"],
        ["4", "5", "6", "-"],
        ["1", "2", "3", "*"],
        ["0", "C", "=", "/"]
    ]
    
    var body: some View {
        VStack(spacing: 12) {
            
            // Display
            Text(display)
                .font(.system(size: 40))
                .frame(maxWidth: .infinity, alignment: .trailing)
                .padding()
            
            // Buttons
            ForEach(buttons, id: \.self) { row in
                HStack(spacing: 12) {
                    ForEach(row, id: \.self) { item in
                        Button(action: {
                            buttonTapped(item)
                        }) {
                            Text(item)
                                .font(.title)
                                .frame(width: 70, height: 70)
                                .background(buttonColor(item))
                                .foregroundColor(.white)
                                .cornerRadius(10)
                        }
                    }
                }
            }
        }
        .padding()
    }
    
    // Button Logic
    func buttonTapped(_ value: String) {
        
        if value == "C" {
            display = "0"
            firstNumber = 0
            currentOperation = ""
            
        } else if value == "+" || value == "-" || value == "*" || value == "/" {
            
            firstNumber = Int(display) ?? 0
            currentOperation = value
            display = "0"
            
        } else if value == "=" {
            
            let secondNumber = Int(display) ?? 0
            var result: Int = 0
            
            switch currentOperation {
            case "+":
                result = firstNumber + secondNumber
            case "-":
                result = firstNumber - secondNumber
            case "*":
                result = firstNumber * secondNumber
            case "/":
                result = secondNumber != 0 ? firstNumber / secondNumber : 0
            default:
                break
            }
            
            display = String(result)
            
        } else {
            // Numbers
            if display == "0" {
                display = value
            } else {
                display += value
            }
        }
    }
    
    // Button Color Function
    func buttonColor(_ value: String) -> Color {
        if value == "+" || value == "-" || value == "*" || value == "/" {
            return Color.orange
        } else if value == "C" {
            return Color.red
        } else if value == "=" {
            return Color.green
        } else {
            return Color.gray.opacity(0.6)
        }
    }
}
