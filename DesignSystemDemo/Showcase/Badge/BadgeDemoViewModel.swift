import SwiftUI
import DesignSystem

// MARK: - Demo ViewModel

/// ViewModel для демонстрационного экрана Badge
@MainActor
final class BadgeDemoViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    /// Основной демо компонент
    @Published var mainBadgeVM: BadgeVM
    
    /// Текущее числовое значение
    @Published var currentValue: Int = 1
    
    /// Текущая иконка для Full набора
    @Published var currentIcon: String = "star.fill"
    
    /// Доступные иконки для выбора
    @Published var availableIcons: [String] = ["star.fill", "heart.fill", "bell.fill"]
    
    // MARK: - Initialization
    
    init() {
        // Инициализация основного демо компонента
        self.mainBadgeVM = BadgeVM(
            size: .large,
            set: .basic,
            colorScheme: .natural,
            value: 1,
            iconSystemName: nil,
            isHidden: false
        )
    }
    
    // MARK: - Actions
    
    // MARK: - Size Actions
    
    func setSize(_ size: BadgeVM.Size) {
        mainBadgeVM.size = size
    }
    
    // MARK: - Set Actions
    
    func setSet(_ set: BadgeVM.Set) {
        mainBadgeVM.set = set
        
        // Обновляем иконку для Full набора
        if set == .full && mainBadgeVM.iconSystemName == nil {
            mainBadgeVM.iconSystemName = currentIcon
        } else if set != .full {
            mainBadgeVM.iconSystemName = nil
        }
    }
    
    // MARK: - Color Scheme Actions
    
    func setColorScheme(_ colorScheme: BadgeVM.ColorScheme) {
        mainBadgeVM.colorScheme = colorScheme
    }
    
    // MARK: - Value Actions
    
    func setValue(_ value: Int) {
        currentValue = value
        mainBadgeVM.value = value
    }
    
    func incrementValue() {
        let newValue = currentValue + 1
        setValue(newValue)
    }
    
    func decrementValue() {
        let newValue = max(0, currentValue - 1)
        setValue(newValue)
    }
    
    // MARK: - Icon Actions
    
    func setIcon(_ icon: String) {
        currentIcon = icon
        if mainBadgeVM.set == .full {
            mainBadgeVM.iconSystemName = icon
        }
    }
    
    // MARK: - Visibility Actions
    
    func setHidden(_ hidden: Bool) {
        mainBadgeVM.isHidden = hidden
    }
    
    // MARK: - Quick Actions
    
    func applyQuickValue(_ value: Int) {
        setValue(value)
    }
    
    func applyQuickIcon(_ icon: String) {
        setIcon(icon)
    }
    
}
