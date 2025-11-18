import SwiftUI
import DesignSystem

struct CheckboxStateControlSection: View {
    @ObservedObject var viewModel: CheckboxDemoViewModel
    
    // Локальное состояние для отслеживания изменений
    @State private var isSelected: Bool
    @State private var isDisabled: Bool
    
    init(viewModel: CheckboxDemoViewModel) {
        self.viewModel = viewModel
        self._isSelected = State(initialValue: viewModel.mainCheckboxVM.isSelected)
        self._isDisabled = State(initialValue: viewModel.mainCheckboxVM.isDisabled)
    }
    
    var body: some View {
        SectionCard(title: "Состояние") {
            VStack(spacing: 12) {
                HStack {
                    Toggle("Selected", isOn: $isSelected)
                        .font(.subheadline)
                        .onChange(of: isSelected) { _, newValue in
                            viewModel.setSelected(newValue)
                        }
                    
                    Spacer()
                    
                    Toggle("Disabled", isOn: $isDisabled)
                        .font(.subheadline)
                        .onChange(of: isDisabled) { _, newValue in
                            viewModel.setDisabled(newValue)
                        }
                }
            }
        }
        .onReceive(viewModel.mainCheckboxVM.$isSelected) { newValue in
            isSelected = newValue
        }
        .onReceive(viewModel.mainCheckboxVM.$isDisabled) { newValue in
            isDisabled = newValue
        }
    }
}

