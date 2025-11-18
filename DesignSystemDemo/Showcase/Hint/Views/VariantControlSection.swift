import SwiftUI
import DesignSystem

// MARK: - Variant Control Section

/// Секция управления вариантом расположения текста
struct VariantControlSection: View {
    @ObservedObject var viewModel: HintDemoViewModel
    
    @State private var selectedVariant: HintVM.Variant
    
    init(viewModel: HintDemoViewModel) {
        self.viewModel = viewModel
        self._selectedVariant = State(initialValue: viewModel.currentVariant)
    }
    
    var body: some View {
        SectionCard(title: "Вариант расположения") {
            HStack(spacing: 8) {
                ForEach(HintVM.Variant.allCases) { variant in
                    ChipsView(
                        label: variant.displayName,
                        isSelected: selectedVariant == variant,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        selectedVariant = variant
                        viewModel.setVariant(variant)
                    }
                }
                
                Spacer()
            }
        }
        .onReceive(viewModel.$currentVariant) { newVariant in
            selectedVariant = newVariant
        }
    }
}

// MARK: - Previews

#Preview("Variant Control Section") {
    VariantControlSection(viewModel: HintDemoViewModel())
        .padding()
}
