import SwiftUI
import DesignSystem

// MARK: - Demo ViewModel

/// ViewModel для демонстрационного экрана
@MainActor
final class ChipsDemoViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    /// Основной демо чип
    @Published var mainChipVM: ChipsVM
    
    /// Текущий символ для иконки
    @Published var currentIconSymbol: String = "star.fill"
    
    /// Текущий текст лейбла
    @Published var currentLabelText: String = "Демо чип"
    
    /// Включен ли лейбл
    @Published var isLabelEnabled: Bool = true
    
    
    // MARK: - Initialization
    
    init() {
        // Инициализация основного демо чипа
        self.mainChipVM = ChipsVM(
            isSelected: false,
            isDisabled: false,
            size: .large,
            iconMode: .left(systemName: "star.fill"),
            label: "Демо чип"
        )
    }
    
    
    
    // MARK: - Actions
    
    // MARK: - Size Actions
    
    func setSize(_ size: ChipsVM.Size) {
        print("🔄 setSize called: \(size)")
        mainChipVM.size = size
        print("✅ mainChipVM.size updated to: \(mainChipVM.size)")
    }
    
    // MARK: - Icon Actions
    
    func setIconMode(_ iconMode: ChipsVM.IconMode) {
        mainChipVM.iconMode = iconMode
    }
    
    func updateIconSymbol(_ symbol: String) {
        currentIconSymbol = symbol
        // Обновляем иконку если она активна
        switch mainChipVM.iconMode {
        case .left:
            mainChipVM.iconMode = .left(systemName: symbol)
        case .right:
            mainChipVM.iconMode = .right(systemName: symbol)
        case .none:
            break
        }
    }
    
    // MARK: - State Actions
    
    func setEnabled(_ enabled: Bool) {
        mainChipVM.isDisabled = !enabled
    }
    
    func toggleSelected() {
        mainChipVM.isSelected.toggle()
    }
    
    func toggleMainChipSelected() {
        print("🔄 Main chip tap detected, state: \(mainChipVM.isSelected)")
    }
    
    // MARK: - Label Actions
    
    func setLabelEnabled(_ enabled: Bool) {
        isLabelEnabled = enabled
        mainChipVM.label = enabled ? currentLabelText : nil
    }
    
    func updateLabelText(_ text: String) {
        currentLabelText = text
        if isLabelEnabled {
            mainChipVM.label = text
        }
    }
    
    // MARK: - Quick Actions
    
    func applyQuickIcon(_ symbol: String) {
        currentIconSymbol = symbol
        switch mainChipVM.iconMode {
        case .left:
            mainChipVM.iconMode = .left(systemName: symbol)
        case .right:
            mainChipVM.iconMode = .right(systemName: symbol)
        case .none:
            mainChipVM.iconMode = .left(systemName: symbol)
        }
    }
    
    func applyQuickLabel(_ text: String) {
        currentLabelText = text
        if isLabelEnabled {
            mainChipVM.label = text
        }
    }
}
