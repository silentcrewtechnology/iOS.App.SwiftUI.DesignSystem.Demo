import SwiftUI
import DesignSystem
import Combine

// MARK: - Demo ViewModel

/// ViewModel для демонстрации компонента Input
@MainActor
final class InputDemoViewModel: ObservableObject {
    
    // MARK: - Properties
    
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Published Properties
    
    /// Основной компонент Input для демонстрации
    @Published var mainInputVM: InputVM
    
    /// Текущий текст в поле ввода
    @Published var currentText: String = ""
    
    /// Текущий плейсхолдер
    @Published var currentPlaceholder: String = "Enter text..."
    
    /// Текущий лейбл
    @Published var currentLabel: String = "Label"
    
    /// Текущая подсказка
    @Published var currentHint: String = "Hint text"
    
    /// Текущий левый hint
    @Published var currentLeftHint: String = "Left hint"
    
    /// Текущий правый hint
    @Published var currentRightHint: String = "Right hint"
    
    /// Текущий вариант расположения hint
    @Published var currentHintVariant: HintVM.Variant = .left
    
    /// Текущий набор элементов
    @Published var currentSet: InputVM.Set = .simple
    
    /// Текущее состояние
    @Published var currentState: InputVM.State = .default
    
    /// Текущая видимость лейбла
    @Published var currentLabelVisibility: InputVM.Visibility = .on
    
    /// Текущее заполненное состояние (read-only, основано на тексте)
    @Published public var currentIsFilled: Bool = false
    
    // MARK: - Initialization
    
    init() {
        self.mainInputVM = InputVM(
            text: "",
            placeholder: "Enter text...",
            label: "Label",
            hint: "Hint text",
            leftHint: "Left hint",
            rightHint: "Right hint",
            hintVariant: .left,
            set: .simple,
            state: .default,
            labelVisibility: .on,
            isFilled: false
        )
        
        // Устанавливаем начальное значение
        currentIsFilled = !mainInputVM.text.isEmpty
        
        // Отслеживаем изменения в mainInputVM.text
        mainInputVM.$text
            .map { !$0.isEmpty }
            .assign(to: \.currentIsFilled, on: self)
            .store(in: &cancellables)
    }
    
    // MARK: - Actions
    
    /// Установить набор элементов
    /// - Parameter set: Новый набор элементов
    func setSet(_ set: InputVM.Set) {
        currentSet = set
        updateMainInputVM()
    }
    
    /// Установить состояние
    /// - Parameter state: Новое состояние
    func setState(_ state: InputVM.State) {
        currentState = state
        updateMainInputVM()
    }
    
    /// Установить видимость лейбла
    /// - Parameter visibility: Новая видимость лейбла
    func setLabelVisibility(_ visibility: InputVM.Visibility) {
        currentLabelVisibility = visibility
        updateMainInputVM()
    }
    
    
    /// Обновить текст
    /// - Parameter text: Новый текст
    func updateText(_ text: String) {
        currentText = text
        updateMainInputVM()
    }
    
    /// Обновить плейсхолдер
    /// - Parameter placeholder: Новый плейсхолдер
    func updatePlaceholder(_ placeholder: String) {
        currentPlaceholder = placeholder
        updateMainInputVM()
    }
    
    /// Обновить лейбл
    /// - Parameter label: Новый лейбл
    func updateLabel(_ label: String) {
        currentLabel = label
        updateMainInputVM()
    }
    
    /// Обновить подсказку
    /// - Parameter hint: Новая подсказка
    func updateHint(_ hint: String) {
        currentHint = hint
        updateMainInputVM()
    }
    
    /// Установить вариант расположения hint
    /// - Parameter variant: Новый вариант расположения hint
    func setHintVariant(_ variant: HintVM.Variant) {
        currentHintVariant = variant
        updateMainInputVM()
    }
    
    /// Обновить левый hint
    /// - Parameter hint: Новый левый hint
    func updateLeftHint(_ hint: String) {
        currentLeftHint = hint
        updateMainInputVM()
    }
    
    /// Обновить правый hint
    /// - Parameter hint: Новый правый hint
    func updateRightHint(_ hint: String) {
        currentRightHint = hint
        updateMainInputVM()
    }
    
    // MARK: - Private Methods
    
    /// Обновить основной компонент Input
    private func updateMainInputVM() {
        // Не перезаписываем текст, если он уже есть в mainInputVM
        if mainInputVM.text.isEmpty {
            mainInputVM.text = currentText
        }
        mainInputVM.placeholder = currentPlaceholder
        mainInputVM.label = currentLabel.isEmpty ? nil : currentLabel
        mainInputVM.hint = currentHint.isEmpty ? nil : currentHint
        mainInputVM.leftHint = currentLeftHint.isEmpty ? nil : currentLeftHint
        mainInputVM.rightHint = currentRightHint.isEmpty ? nil : currentRightHint
        mainInputVM.hintVariant = currentHintVariant
        mainInputVM.set = currentSet
        mainInputVM.state = currentState
        mainInputVM.labelVisibility = currentLabelVisibility
    }
}
