import SwiftUI
import DesignSystem

// MARK: - Size Control Section

/// Секция управления размером чипа
struct SizeControlSection: View {
    @ObservedObject var viewModel: ChipsDemoViewModel
    
    // Локальное состояние для отслеживания изменений
    @State private var selectedSize: ChipsVM.Size
    
    init(viewModel: ChipsDemoViewModel) {
        self.viewModel = viewModel
        self._selectedSize = State(initialValue: viewModel.mainChipVM.size)
    }
    
    var body: some View {
        SectionCard(title: "Размер") {
            HStack(spacing: 8) {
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
                
                Spacer()
            }
        }
        .onReceive(viewModel.mainChipVM.$size) { newSize in
            selectedSize = newSize
        }
    }
}

// MARK: - Previews

#Preview("Size Control Section") {
    SizeControlSection(viewModel: ChipsDemoViewModel())
        .padding()
}
