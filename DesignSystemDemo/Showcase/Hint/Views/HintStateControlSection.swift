import SwiftUI
import DesignSystem

// MARK: - State Control Section

/// Секция управления состоянием компонента
struct HintStateControlSection: View {
    @ObservedObject var viewModel: HintDemoViewModel
    
    @State private var selectedState: HintVM.State
    
    init(viewModel: HintDemoViewModel) {
        self.viewModel = viewModel
        self._selectedState = State(initialValue: viewModel.currentState)
    }
    
    var body: some View {
        SectionCard(title: "Состояние") {
            HStack(spacing: 8) {
                ForEach(HintVM.State.allCases) { state in
                    ChipsView(
                        label: state.displayName,
                        isSelected: selectedState == state,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        selectedState = state
                        viewModel.setState(state)
                    }
                }
                
                Spacer()
            }
        }
        .onReceive(viewModel.$currentState) { newState in
            selectedState = newState
        }
    }
}

// MARK: - Previews

#Preview("State Control Section") {
    HintStateControlSection(viewModel: HintDemoViewModel())
        .padding()
}
