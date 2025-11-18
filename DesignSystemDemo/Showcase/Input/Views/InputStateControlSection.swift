import SwiftUI
import DesignSystem

// MARK: - State Control Section

/// Секция управления состоянием компонента
struct InputStateControlSection: View {
    @ObservedObject var viewModel: InputDemoViewModel
    
    @State private var selectedState: InputVM.State
    
    init(viewModel: InputDemoViewModel) {
        self.viewModel = viewModel
        self._selectedState = State(initialValue: viewModel.currentState)
    }
    
    var body: some View {
        SectionCard(title: "Состояние") {
            HStack(spacing: 8) {
                ForEach(InputVM.State.allCases) { state in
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
    InputStateControlSection(viewModel: InputDemoViewModel())
        .padding()
}
