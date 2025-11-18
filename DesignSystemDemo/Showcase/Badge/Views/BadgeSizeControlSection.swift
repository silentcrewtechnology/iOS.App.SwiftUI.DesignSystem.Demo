import SwiftUI
import DesignSystem

// MARK: - Size Control Section

/// Секция управления размером компонента
struct BadgeSizeControlSection: View {
    @ObservedObject var viewModel: BadgeDemoViewModel
    
    // Локальное состояние для отслеживания изменений
    @State private var selectedSize: BadgeVM.Size
    
    init(viewModel: BadgeDemoViewModel) {
        self.viewModel = viewModel
        self._selectedSize = State(initialValue: viewModel.mainBadgeVM.size)
    }
    
    var body: some View {
        SectionCard(title: "Размер") {
            HStack(spacing: 8) {
                ChipsView(
                    label: "Small",
                    isSelected: selectedSize == .small,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedSize = .small
                    viewModel.setSize(.small)
                }
                
                ChipsView(
                    label: "Large",
                    isSelected: selectedSize == .large,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedSize = .large
                    viewModel.setSize(.large)
                }
                
                Spacer()
            }
        }
        .onReceive(viewModel.mainBadgeVM.$size) { newSize in
            selectedSize = newSize
        }
    }
}

// MARK: - Previews

#Preview("Size Control Section") {
    BadgeSizeControlSection(viewModel: BadgeDemoViewModel())
        .padding()
}
