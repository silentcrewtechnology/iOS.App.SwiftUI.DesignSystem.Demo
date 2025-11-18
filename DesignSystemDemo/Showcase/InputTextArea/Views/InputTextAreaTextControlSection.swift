import SwiftUI
import DesignSystem

// MARK: - Text Control Section

/// Секция управления текстовыми полями
struct InputTextAreaTextControlSection: View {
    @ObservedObject var viewModel: InputTextAreaDemoViewModel
    
    var body: some View {
        SectionCard(title: "Текстовые поля") {
            VStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Placeholder")
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    TextField("Введите placeholder...", text: $viewModel.currentPlaceholder)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .onChange(of: viewModel.currentPlaceholder) { _, newValue in
                            viewModel.updatePlaceholder(newValue)
                        }
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Label")
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    TextField("Введите label...", text: $viewModel.currentLabel)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .onChange(of: viewModel.currentLabel) { _, newValue in
                            viewModel.updateLabel(newValue)
                        }
                }
            }
        }
    }
}

// MARK: - Previews

#Preview("Text Control Section") {
    InputTextAreaTextControlSection(viewModel: InputTextAreaDemoViewModel())
        .padding()
}

