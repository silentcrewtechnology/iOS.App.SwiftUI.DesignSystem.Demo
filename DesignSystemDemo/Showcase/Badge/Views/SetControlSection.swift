import SwiftUI
import DesignSystem

// MARK: - Set Control Section

/// Секция управления набором компонента
struct SetControlSection: View {
    @ObservedObject var viewModel: BadgeDemoViewModel
    
    // Локальное состояние для отслеживания изменений
    @State private var selectedSet: BadgeVM.Set
    
    init(viewModel: BadgeDemoViewModel) {
        self.viewModel = viewModel
        self._selectedSet = State(initialValue: viewModel.mainBadgeVM.set)
    }
    
    var body: some View {
        SectionCard(title: "Набор") {
            HStack(spacing: 8) {
                ChipsView(
                    label: "Simple",
                    isSelected: selectedSet == .simple,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedSet = .simple
                    viewModel.setSet(.simple)
                }
                
                ChipsView(
                    label: "Basic",
                    isSelected: selectedSet == .basic,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedSet = .basic
                    viewModel.setSet(.basic)
                }
                
                ChipsView(
                    label: "Full",
                    isSelected: selectedSet == .full,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedSet = .full
                    viewModel.setSet(.full)
                }
                
                Spacer()
            }
        }
        .onReceive(viewModel.mainBadgeVM.$set) { newSet in
            selectedSet = newSet
        }
    }
}

// MARK: - Previews

#Preview("Set Control Section") {
    SetControlSection(viewModel: BadgeDemoViewModel())
        .padding()
}
