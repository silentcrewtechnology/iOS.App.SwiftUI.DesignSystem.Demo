import SwiftUI
import DesignSystem

// MARK: - Hint Control Section

/// Секция управления hint для компонента InputTextArea
struct InputTextAreaHintControlSection: View {
    @ObservedObject var viewModel: InputTextAreaDemoViewModel
    
    @State private var selectedVariant: HintVM.Variant
    @State private var leftText: String = "Минимум 10"
    @State private var rightText: String = "Максимум 200"
    @State private var centerText: String = "Подсказка"
    
    init(viewModel: InputTextAreaDemoViewModel) {
        self.viewModel = viewModel
        self._selectedVariant = State(initialValue: viewModel.currentHintVariant)
    }
    
    var body: some View {
        SectionCard(title: "Hint настройки") {
            VStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Вариант расположения")
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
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
                                updateHint()
                            }
                        }
                        Spacer()
                    }
                }
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Текст hint")
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    switch selectedVariant {
                    case .both:
                        VStack(spacing: 8) {
                            TextField("Левый текст", text: $leftText)
                                .textFieldStyle(.roundedBorder)
                                .onChange(of: leftText) { _, _ in updateHint() }
                            
                            TextField("Правый текст", text: $rightText)
                                .textFieldStyle(.roundedBorder)
                                .onChange(of: rightText) { _, _ in updateHint() }
                        }
                    case .left:
                        TextField("Левый текст", text: $leftText)
                            .textFieldStyle(.roundedBorder)
                            .onChange(of: leftText) { _, _ in updateHint() }
                    case .right:
                        TextField("Правый текст", text: $rightText)
                            .textFieldStyle(.roundedBorder)
                            .onChange(of: rightText) { _, _ in updateHint() }
                    case .center:
                        TextField("Центрированный текст", text: $centerText)
                            .textFieldStyle(.roundedBorder)
                            .onChange(of: centerText) { _, _ in updateHint() }
                    }
                }
            }
        }
        .onAppear {
            initializeFromCurrentHint()
            updateHint()
        }
    }
    
    // MARK: - Private Methods
    
    private func initializeFromCurrentHint() {
        leftText = viewModel.currentLeftHint
        rightText = viewModel.currentRightHint
        centerText = viewModel.currentHint
    }
    
    private func updateHint() {
        switch selectedVariant {
        case .left:
            viewModel.updateLeftHint(leftText)
            viewModel.updateRightHint("")
            viewModel.currentHint = leftText
        case .right:
            viewModel.updateLeftHint("")
            viewModel.updateRightHint(rightText)
            viewModel.currentHint = rightText
        case .center:
            viewModel.updateLeftHint("")
            viewModel.updateRightHint("")
            viewModel.currentHint = centerText
        case .both:
            viewModel.updateLeftHint(leftText)
            viewModel.updateRightHint(rightText)
            viewModel.currentHint = ""
        }
        
        viewModel.setHintVariant(selectedVariant)
    }
}

// MARK: - Previews

#Preview("Hint Control Section") {
    InputTextAreaHintControlSection(viewModel: InputTextAreaDemoViewModel())
        .padding()
}

