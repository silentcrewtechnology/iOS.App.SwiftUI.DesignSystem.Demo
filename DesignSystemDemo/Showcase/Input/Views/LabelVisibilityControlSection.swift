import SwiftUI
import DesignSystem

// MARK: - Label Visibility Control Section

/// Секция управления видимостью лейбла
struct LabelVisibilityControlSection: View {
    @ObservedObject var viewModel: InputDemoViewModel
    
    @State private var selectedVisibility: InputVM.Visibility
    
    init(viewModel: InputDemoViewModel) {
        self.viewModel = viewModel
        self._selectedVisibility = State(initialValue: viewModel.currentLabelVisibility)
    }
    
    var body: some View {
        SectionCard(title: "Видимость лейбла") {
            HStack(spacing: 8) {
                ForEach(InputVM.Visibility.allCases) { visibility in
                    ChipsView(
                        label: visibility.displayName,
                        isSelected: selectedVisibility == visibility,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        selectedVisibility = visibility
                        viewModel.setLabelVisibility(visibility)
                    }
                }
                Spacer()
            }
        }
        .onReceive(viewModel.$currentLabelVisibility) { newVisibility in
            selectedVisibility = newVisibility
        }
    }
}

// MARK: - Previews

#Preview("Label Visibility Control Section") {
    LabelVisibilityControlSection(viewModel: InputDemoViewModel())
        .padding()
}
