import SwiftUI
import DesignSystem

// MARK: - Label Control Section

/// Секция управления лейблом чипа
struct LabelControlSection: View {
    @ObservedObject var viewModel: ChipsDemoViewModel
    
    var body: some View {
        SectionCard(title: "Лейбл") {
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 8) {
                    ChipsView(
                        label: "Label On",
                        isSelected: viewModel.isLabelEnabled,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        viewModel.setLabelEnabled(true)
                    }
                    
                    ChipsView(
                        label: "Label Off",
                        isSelected: !viewModel.isLabelEnabled,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        viewModel.setLabelEnabled(false)
                    }
                    
                    Spacer()
                }
                
                // Поле для ввода текста
                HStack {
                    TextField("Label text", text: $viewModel.currentLabelText)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    ApplyButton("Apply") {
                        viewModel.updateLabelText(viewModel.currentLabelText)
                    }
                }
            }
        }
    }
}

// MARK: - Previews

#Preview("Label Control Section") {
    LabelControlSection(viewModel: ChipsDemoViewModel())
        .padding()
}
