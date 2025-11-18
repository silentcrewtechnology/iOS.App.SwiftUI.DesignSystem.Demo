import SwiftUI
import DesignSystem

// MARK: - Demo ViewModel

/// ViewModel для демо экрана компонента Checkbox
@MainActor
final class CheckboxDemoViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var mainCheckboxVM: CheckboxVM
    @Published var currentIsSelected: Bool = false
    @Published var currentIsDisabled: Bool = false
    
    // MARK: - Initialization
    
    init() {
        self.mainCheckboxVM = CheckboxVM(
            isSelected: false,
            isDisabled: false
        )
    }
    
    // MARK: - Actions
    
    func setSelected(_ isSelected: Bool) {
        currentIsSelected = isSelected
        mainCheckboxVM.isSelected = isSelected
    }
    
    func setDisabled(_ isDisabled: Bool) {
        currentIsDisabled = isDisabled
        mainCheckboxVM.isDisabled = isDisabled
    }
    
    func applyChanges() {
        // Применить все изменения к основному компоненту
        mainCheckboxVM.isSelected = currentIsSelected
        mainCheckboxVM.isDisabled = currentIsDisabled
    }
}
