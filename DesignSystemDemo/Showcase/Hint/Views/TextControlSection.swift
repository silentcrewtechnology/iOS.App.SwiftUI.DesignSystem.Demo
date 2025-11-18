import SwiftUI
import DesignSystem

// MARK: - Text Control Section

/// Секция управления текстом
struct TextControlSection: View {
    @ObservedObject var viewModel: HintDemoViewModel
    
    var body: some View {
        SectionCard(title: "Текст") {
            VStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Левый текст")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    TextField("Введите левый текст", text: Binding(
                        get: { viewModel.leftText },
                        set: { viewModel.setLeftText($0) }
                    ))
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Правый текст")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    TextField("Введите правый текст", text: Binding(
                        get: { viewModel.rightText },
                        set: { viewModel.setRightText($0) }
                    ))
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Центрированный текст")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    TextField("Введите центрированный текст", text: Binding(
                        get: { viewModel.centerText },
                        set: { viewModel.setCenterText($0) }
                    ))
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                }
            }
        }
    }
}

// MARK: - Previews

#Preview("Text Control Section") {
    TextControlSection(viewModel: HintDemoViewModel())
        .padding()
}
