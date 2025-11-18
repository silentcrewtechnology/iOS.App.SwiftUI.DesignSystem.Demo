import SwiftUI
import DesignSystem

// MARK: - Icon Control Section

/// Секция управления иконкой чипа
struct IconControlSection: View {
    @ObservedObject var viewModel: ChipsDemoViewModel
    
    // Локальное состояние для отслеживания изменений
    @State private var selectedIconMode: ChipsVM.IconMode
    
    init(viewModel: ChipsDemoViewModel) {
        self.viewModel = viewModel
        self._selectedIconMode = State(initialValue: viewModel.mainChipVM.iconMode)
    }
    
    var body: some View {
        SectionCard(title: "Иконка") {
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 8) {
                    ChipsView(
                        label: "None",
                        isSelected: selectedIconMode == .none,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        selectedIconMode = .none
                        viewModel.setIconMode(.none)
                    }
                    
                    ChipsView(
                        label: "Left",
                        isSelected: selectedIconMode == .left(systemName: "star.fill"),
                        isDisabled: false,
                        size: .small,
                        iconMode: .left(systemName: "star.fill")
                    ) {
                        selectedIconMode = .left(systemName: viewModel.currentIconSymbol)
                        viewModel.setIconMode(.left(systemName: viewModel.currentIconSymbol))
                    }
                    
                    ChipsView(
                        label: "Right",
                        isSelected: selectedIconMode == .right(systemName: "star.fill"),
                        isDisabled: false,
                        size: .small,
                        iconMode: .right(systemName: "star.fill")
                    ) {
                        selectedIconMode = .right(systemName: viewModel.currentIconSymbol)
                        viewModel.setIconMode(.right(systemName: viewModel.currentIconSymbol))
                    }
                    
                    Spacer()
                }
                
                // Поле для ввода символа
                HStack {
                    TextField("SF Symbol", text: $viewModel.currentIconSymbol)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    
                    ApplyButton("Apply") {
                        viewModel.updateIconSymbol(viewModel.currentIconSymbol)
                    }
                }
            }
        }
        .onReceive(viewModel.mainChipVM.$iconMode) { newIconMode in
            selectedIconMode = newIconMode
        }
    }
}

// MARK: - Previews

#Preview("Icon Control Section") {
    IconControlSection(viewModel: ChipsDemoViewModel())
        .padding()
}
