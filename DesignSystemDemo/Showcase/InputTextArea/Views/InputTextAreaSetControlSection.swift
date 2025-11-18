import SwiftUI
import DesignSystem

// MARK: - Set Control Section

/// Секция управления набором элементов (Set)
struct InputTextAreaSetControlSection: View {
    @ObservedObject var viewModel: InputTextAreaDemoViewModel
    
    @State private var selectedSet: InputTextAreaVM.Set
    
    init(viewModel: InputTextAreaDemoViewModel) {
        self.viewModel = viewModel
        self._selectedSet = State(initialValue: viewModel.currentSet)
    }
    
    var body: some View {
        SectionCard(title: "Набор элементов (Set)") {
            HStack(spacing: 8) {
                ForEach(InputTextAreaVM.Set.allCases) { set in
                    ChipsView(
                        label: set.displayName,
                        isSelected: selectedSet == set,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        selectedSet = set
                        viewModel.setSet(set)
                    }
                }
                Spacer()
            }
        }
        .onReceive(viewModel.$currentSet) { newSet in
            selectedSet = newSet
        }
    }
}

// MARK: - Previews

#Preview("Set Control Section") {
    InputTextAreaSetControlSection(viewModel: InputTextAreaDemoViewModel())
        .padding()
}

