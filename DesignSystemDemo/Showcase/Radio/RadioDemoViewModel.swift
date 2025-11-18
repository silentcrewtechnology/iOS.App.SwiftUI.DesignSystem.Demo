import SwiftUI
import DesignSystem

// MARK: - Demo ViewModel

/// ViewModel для демо экрана компонента Radio
@MainActor
final class RadioDemoViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var mainRadioVM: RadioVM
    @Published var currentIsSelected: Bool = false
    @Published var currentIsDisabled: Bool = false
    
    // MARK: - Initialization
    
    init() {
        self.mainRadioVM = RadioVM(
            isSelected: false,
            isDisabled: false
        )
    }
    
    // MARK: - Actions
    
    func setSelected(_ isSelected: Bool) {
        currentIsSelected = isSelected
        mainRadioVM.isSelected = isSelected
    }
    
    func setDisabled(_ isDisabled: Bool) {
        currentIsDisabled = isDisabled
        mainRadioVM.isDisabled = isDisabled
    }
    
    func applyChanges() {
        // Применить все изменения к основному компоненту
        mainRadioVM.isSelected = currentIsSelected
        mainRadioVM.isDisabled = currentIsDisabled
    }
}

