import SwiftUI
import DesignSystem

// MARK: - Simple Examples View

/// Простые примеры использования компонента Input
struct InputSimpleExamplesView: View {
    @State private var text1 = ""
    @State private var text2 = ""
    @State private var text3 = ""
    @State private var text4 = ""
    @State private var text5 = ""
    @State private var text6 = ""
    
    var body: some View {
        VStack(spacing: 20) {
            // Простой Input
            VStack(alignment: .leading, spacing: 8) {
                Text("Простой Input")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                InputView(
                    text: $text1,
                    placeholder: "Enter your name...",
                    label: "Name",
                    hint: "Please enter your full name"
                )
            }
            
            // Input с иконкой
            VStack(alignment: .leading, spacing: 8) {
                Text("Input с иконкой")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                InputView(
                    text: $text2,
                    placeholder: "Search...",
                    label: "Search",
                    set: .icon(systemName: "magnifyingglass")
                )
            }
            
            // Input с префиксом
            VStack(alignment: .leading, spacing: 8) {
                Text("Input с префиксом")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                InputView(
                    text: $text3,
                    placeholder: "0.00",
                    label: "Amount",
                    set: .prefix("USD")
                )
            }
            
            // Input в состоянии ошибки
            VStack(alignment: .leading, spacing: 8) {
                Text("Input в состоянии ошибки")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                InputView(
                    text: $text4,
                    placeholder: "email@example.com",
                    label: "Email",
                    hint: "Please enter a valid email address",
                    state: .error
                )
            }
            
            // Input в отключенном состоянии
            VStack(alignment: .leading, spacing: 8) {
                Text("Input в отключенном состоянии")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                InputView(
                    text: $text5,
                    placeholder: "This field is disabled",
                    label: "Disabled Field",
                    hint: "This field cannot be edited",
                    state: .disabled
                )
            }
            
            // Input без лейбла
            VStack(alignment: .leading, spacing: 8) {
                Text("Input без лейбла")
                    .font(.headline)
                    .fontWeight(.semibold)
                
                InputView(
                    text: $text6,
                    placeholder: "Enter text without label...",
                    labelVisibility: .off
                )
            }
        }
    }
}

// MARK: - Previews

#Preview("Simple Examples") {
    ScrollView {
        InputSimpleExamplesView()
            .padding()
    }
}

#Preview("Light Theme") {
    ScrollView {
        InputSimpleExamplesView()
            .padding()
    }
    .preferredColorScheme(.light)
}

#Preview("Dark Theme") {
    ScrollView {
        InputSimpleExamplesView()
            .padding()
    }
    .preferredColorScheme(.dark)
}
