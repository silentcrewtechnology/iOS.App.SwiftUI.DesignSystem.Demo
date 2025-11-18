import SwiftUI
import DesignSystem

// MARK: - Filled Control Section

/// Секция управления заполненным состоянием
struct InputTextAreaFilledControlSection: View {
    @ObservedObject var viewModel: InputTextAreaDemoViewModel
    
    var body: some View {
        SectionCard(title: "Заполненное состояние") {
            HStack(spacing: 8) {
                ChipsView(
                    label: "Empty",
                    isSelected: !viewModel.currentIsFilled,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    viewModel.mainInputTextAreaVM.text = ""
                }
                
                ChipsView(
                    label: "Filled",
                    isSelected: viewModel.currentIsFilled,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    if viewModel.mainInputTextAreaVM.text.isEmpty {
                        viewModel.mainInputTextAreaVM.text = "Пример текста\nС новой строкой"
                    }
                }
                
                Spacer()
            }
        }
    }
}

// MARK: - Previews

#Preview("Filled Control Section") {
    InputTextAreaFilledControlSection(viewModel: InputTextAreaDemoViewModel())
        .padding()
}

