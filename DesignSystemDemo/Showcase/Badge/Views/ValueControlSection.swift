import SwiftUI
import DesignSystem

// MARK: - Value Control Section

/// Секция управления числовым значением компонента
struct ValueControlSection: View {
    @ObservedObject var viewModel: BadgeDemoViewModel
    
    @State private var textInput: String = "1"
    
    var body: some View {
        SectionCard(title: "Значение") {
            VStack(spacing: 12) {
                // Кнопки инкремент/декремент
                HStack(spacing: 12) {
                    Button("-") {
                        viewModel.decrementValue()
                        textInput = "\(viewModel.currentValue)"
                    }
                    .frame(width: 44, height: 44)
                    .background(Color(.systemGray5))
                    .foregroundColor(.primary)
                    .clipShape(Circle())
                    
                    Text("\(viewModel.currentValue)")
                        .font(.title2)
                        .fontWeight(.semibold)
                        .frame(minWidth: 60)
                    
                    Button("+") {
                        viewModel.incrementValue()
                        textInput = "\(viewModel.currentValue)"
                    }
                    .frame(width: 44, height: 44)
                    .background(Color(.systemGray5))
                    .foregroundColor(.primary)
                    .clipShape(Circle())
                }
                
                // Поле ввода
                HStack(spacing: 8) {
                    TextField("Введите значение", text: $textInput)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .keyboardType(.numberPad)
                        .onSubmit {
                            if let value = Int(textInput) {
                                viewModel.setValue(value)
                            }
                        }
                    
                    ApplyButton("Применить") {
                        if let value = Int(textInput) {
                            viewModel.setValue(value)
                        }
                    }
                }
                
                // Быстрые значения
                HStack(spacing: 8) {
                    Text("Быстрые значения:")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    ForEach([1, 7, 42, 100], id: \.self) { value in
                        Button("\(value)") {
                            viewModel.applyQuickValue(value)
                            textInput = "\(value)"
                        }
                        .font(.caption)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(Color(.systemGray6))
                        .foregroundColor(.primary)
                        .clipShape(Capsule())
                    }
                }
            }
        }
        .onReceive(viewModel.$currentValue) { newValue in
            textInput = "\(newValue)"
        }
    }
}

// MARK: - Previews

#Preview("Value Control Section") {
    ValueControlSection(viewModel: BadgeDemoViewModel())
        .padding()
}
