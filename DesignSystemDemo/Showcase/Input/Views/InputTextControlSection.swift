import SwiftUI
import DesignSystem

// MARK: - Text Control Section

/// Секция управления текстовыми полями
struct InputTextControlSection: View {
    @ObservedObject var viewModel: InputDemoViewModel
    
    var body: some View {
        SectionCard(title: "Текстовые поля") {
            VStack(spacing: 16) {
                // Placeholder
                VStack(alignment: .leading, spacing: 8) {
                    Text("Placeholder")
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    TextField("Enter placeholder...", text: $viewModel.currentPlaceholder)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .onChange(of: viewModel.currentPlaceholder) { _, newValue in
                            viewModel.updatePlaceholder(newValue)
                        }
                }
                
                // Label
                VStack(alignment: .leading, spacing: 8) {
                    Text("Label")
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    TextField("Enter label...", text: $viewModel.currentLabel)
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
    InputTextControlSection(viewModel: InputDemoViewModel())
        .padding()
}
