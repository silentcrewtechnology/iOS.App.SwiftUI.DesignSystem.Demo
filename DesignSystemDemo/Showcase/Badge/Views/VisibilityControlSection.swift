import SwiftUI
import DesignSystem

// MARK: - Visibility Control Section

/// Секция управления видимостью компонента
struct VisibilityControlSection: View {
    @ObservedObject var viewModel: BadgeDemoViewModel
    
    // Локальное состояние для отслеживания изменений
    @State private var isHidden: Bool
    
    init(viewModel: BadgeDemoViewModel) {
        self.viewModel = viewModel
        self._isHidden = State(initialValue: viewModel.mainBadgeVM.isHidden)
    }
    
    var body: some View {
        SectionCard(title: "Видимость") {
            HStack(spacing: 8) {
                ChipsView(
                    label: "Видимый",
                    isSelected: !isHidden,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    isHidden = false
                    viewModel.setHidden(false)
                }
                
                ChipsView(
                    label: "Скрытый",
                    isSelected: isHidden,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    isHidden = true
                    viewModel.setHidden(true)
                }
                
                Spacer()
            }
        }
        .onReceive(viewModel.mainBadgeVM.$isHidden) { newHidden in
            isHidden = newHidden
        }
    }
}

// MARK: - Previews

#Preview("Visibility Control Section") {
    VisibilityControlSection(viewModel: BadgeDemoViewModel())
        .padding()
}
