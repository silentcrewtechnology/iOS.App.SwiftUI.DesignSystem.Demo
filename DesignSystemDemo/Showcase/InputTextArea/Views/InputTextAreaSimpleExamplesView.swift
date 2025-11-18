import SwiftUI
import DesignSystem

// MARK: - Simple Examples View

/// Простые примеры использования компонента InputTextArea
struct InputTextAreaSimpleExamplesView: View {
    @State private var descriptionText = ""
    @State private var notesText = ""
    @State private var amountComment = ""
    @State private var errorText = "Некорректные данные\nВведите корректное описание"
    @State private var disabledText = "Это поле нельзя редактировать"
    @State private var simpleText = ""
    
    var body: some View {
        VStack(spacing: 20) {
            VStack(alignment: .leading, spacing: 8) {
                Text("Базовый InputTextArea")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                InputTextAreaView(
                    text: $descriptionText,
                    placeholder: "Опишите задачу...",
                    label: "Описание",
                    hint: "Минимум 10 символов"
                )
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text("InputTextArea c заметкой")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                InputTextAreaView(
                    text: $notesText,
                    placeholder: "Добавьте заметку...",
                    label: "Заметка"
                )
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text("InputTextArea с префиксом")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                InputTextAreaView(
                    text: $amountComment,
                    placeholder: "Комментарий к сумме...",
                    label: "Комментарий",
                    set: .prefix("USD")
                )
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text("InputTextArea в состоянии ошибки")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                InputTextAreaView(
                    text: $errorText,
                    placeholder: "Введите корректное описание...",
                    label: "Описание",
                    hint: "Проверьте корректность данных",
                    state: .error
                )
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text("InputTextArea в отключенном состоянии")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                InputTextAreaView(
                    text: $disabledText,
                    placeholder: "Поле недоступно",
                    label: "Комментарий",
                    hint: "Это поле отключено",
                    state: .disabled
                )
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Text("InputTextArea без лейбла")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                InputTextAreaView(
                    text: $simpleText,
                    placeholder: "Текст без лейбла...",
                    labelVisibility: .off
                )
            }
        }
    }
}

// MARK: - Previews

#Preview("Simple Examples") {
    ScrollView {
        InputTextAreaSimpleExamplesView()
            .padding()
    }
}

#Preview("Light Theme") {
    ScrollView {
        InputTextAreaSimpleExamplesView()
            .padding()
    }
    .preferredColorScheme(.light)
}

#Preview("Dark Theme") {
    ScrollView {
        InputTextAreaSimpleExamplesView()
            .padding()
    }
    .preferredColorScheme(.dark)
}

