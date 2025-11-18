import SwiftUI
import DesignSystem
import Combine

// MARK: - State Control Section

/// Секция управления состоянием чипа
struct ChipsStateControlSection: View {
    @ObservedObject var viewModel: ChipsDemoViewModel
    
    // Локальное состояние для отслеживания изменений
    @State private var isDisabled: Bool
    @State private var isSelected: Bool
    
    init(viewModel: ChipsDemoViewModel) {
        self.viewModel = viewModel
        self._isDisabled = State(initialValue: viewModel.mainChipVM.isDisabled)
        self._isSelected = State(initialValue: viewModel.mainChipVM.isSelected)
    }
    
    // Computed properties для удобства
    private var isEnabled: Bool {
        !isDisabled
    }
    
    var body: some View {
        SectionCard(title: "Состояние") {
            HStack(spacing: 8) {
                ChipsView(
                    label: "Enabled",
                    isSelected: isEnabled,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    isDisabled = false
                    viewModel.setEnabled(true)
                }
                
                ChipsView(
                    label: "Disabled",
                    isSelected: isDisabled,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    isDisabled = true
                    viewModel.setEnabled(false)
                }
                
                ChipsView(
                    label: "Selected",
                    isSelected: isSelected,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    isSelected.toggle()
                    viewModel.toggleSelected()
                }
                
                Spacer()
            }
        }
        .onReceive(viewModel.mainChipVM.$isDisabled) { newValue in
            isDisabled = newValue
        }
        .onReceive(viewModel.mainChipVM.$isSelected) { newValue in
            isSelected = newValue
        }
    }
}

// MARK: - Previews

#Preview("State Control Section") {
    ChipsStateControlSection(viewModel: ChipsDemoViewModel())
        .padding()
}
