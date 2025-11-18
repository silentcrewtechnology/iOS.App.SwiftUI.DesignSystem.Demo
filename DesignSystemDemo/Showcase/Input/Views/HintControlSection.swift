import SwiftUI
import DesignSystem

// MARK: - Hint Control Section

/// Секция управления hint для Input компонента
struct HintControlSection: View {
    @ObservedObject var viewModel: InputDemoViewModel

    @State private var selectedVariant: HintVM.Variant
    @State private var selectedState: HintVM.State
    @State private var leftText: String = "Left hint"
    @State private var rightText: String = "Right hint"
    @State private var centerText: String = "Center hint"

    init(viewModel: InputDemoViewModel) {
        self.viewModel = viewModel
        self._selectedVariant = State(initialValue: viewModel.currentHintVariant)
        self._selectedState = State(initialValue: .default)
    }

    var body: some View {
        SectionCard(title: "Hint настройки") {
            VStack(spacing: 16) {
                // Вариант расположения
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

                // Состояние hint
                VStack(alignment: .leading, spacing: 8) {
                    Text("Состояние hint")
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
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
                                updateHint()
                            }
                        }
                        Spacer()
                    }
                }

                // Текстовые поля в зависимости от варианта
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
            // Инициализируем значения из текущего hint
            initializeFromCurrentHint()
            // Обновляем hint с текущими значениями
            updateHint()
        }
    }

    // MARK: - Private Methods

    private func initializeFromCurrentHint() {
        // Инициализируем значения из текущего hint
        leftText = viewModel.currentLeftHint
        rightText = viewModel.currentRightHint
        centerText = viewModel.currentHint ?? ""
    }

    private func updateHint() {
        // Обновляем тексты hint в зависимости от выбранного варианта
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
            viewModel.currentHint = "" // Для both не используем общий hint
        }
        
        // Обновляем вариант расположения hint
        viewModel.setHintVariant(selectedVariant)
    }
}

// MARK: - Previews

#Preview("Hint Control Section") {
    HintControlSection(viewModel: InputDemoViewModel())
        .padding()
}
