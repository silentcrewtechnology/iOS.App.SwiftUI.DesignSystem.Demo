import SwiftUI
import DesignSystem

// MARK: - Filled Control Section

/// Секция управления заполненным состоянием
struct FilledControlSection: View {
    @ObservedObject var viewModel: InputDemoViewModel
    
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
                    // При клике на Empty - очищаем поле ввода
                    viewModel.mainInputVM.text = ""
                }
                
                ChipsView(
                    label: "Filled",
                    isSelected: viewModel.currentIsFilled,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    // При клике на Filled - добавляем тестовый текст
                    if viewModel.mainInputVM.text.isEmpty {
                        viewModel.mainInputVM.text = "Test"
                    }
                }
                
                Spacer()
            }
        }
    }
}

// MARK: - Previews

#Preview("Filled Control Section") {
    FilledControlSection(viewModel: InputDemoViewModel())
        .padding()
}
