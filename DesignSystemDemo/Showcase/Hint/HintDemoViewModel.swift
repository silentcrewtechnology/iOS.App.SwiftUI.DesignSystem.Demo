import SwiftUI
import DesignSystem

// MARK: - Demo ViewModel

/// ViewModel для демонстрации компонента Hint
@MainActor
final class HintDemoViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var mainHintVM: HintVM
    @Published var currentVariant: HintVM.Variant = .left
    @Published var currentState: HintVM.State = .default
    @Published var leftText: String = "Left hint text"
    @Published var rightText: String = "Right hint text"
    @Published var centerText: String = "Center hint text"
    
    // MARK: - Initialization
    
    init() {
        self.mainHintVM = HintVM(
            variant: .left,
            state: .default,
            leftText: "Left hint text"
        )
    }
    
    // MARK: - Actions
    
    func setVariant(_ variant: HintVM.Variant) {
        currentVariant = variant
        updateMainHint()
    }
    
    func setState(_ state: HintVM.State) {
        currentState = state
        updateMainHint()
    }
    
    func setLeftText(_ text: String) {
        leftText = text
        updateMainHint()
    }
    
    func setRightText(_ text: String) {
        rightText = text
        updateMainHint()
    }
    
    func setCenterText(_ text: String) {
        centerText = text
        updateMainHint()
    }
    
    // MARK: - Private Methods
    
    private func updateMainHint() {
        mainHintVM.variant = currentVariant
        mainHintVM.state = currentState
        mainHintVM.leftText = leftText
        mainHintVM.rightText = rightText
        mainHintVM.centerText = centerText
    }
}
