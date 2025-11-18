import SwiftUI
import DesignSystem
import Combine

// MARK: - Demo ViewModel

/// ViewModel для демонстрации компонента InputTextArea
@MainActor
final class InputTextAreaDemoViewModel: ObservableObject {
    
    // MARK: - Properties
    
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Published Properties
    
    /// Основной компонент InputTextArea для демонстрации
    @Published var mainInputTextAreaVM: InputTextAreaVM
    
    /// Текущий текст в поле ввода
    @Published var currentText: String = ""
    
    /// Текущий плейсхолдер
    @Published var currentPlaceholder: String = "Введите описание..."
    
    /// Текущий лейбл
    @Published var currentLabel: String = "Описание"
    
    /// Текущая подсказка
    @Published var currentHint: String = "От 10 до 200 символов"
    
    /// Текущий левый hint
    @Published var currentLeftHint: String = "Минимум 10"
    
    /// Текущий правый hint
    @Published var currentRightHint: String = "Максимум 200"
    
    /// Текущий вариант расположения hint
    @Published var currentHintVariant: HintVM.Variant = .left
    
    /// Текущий набор элементов
    @Published var currentSet: InputTextAreaVM.Set = .simple
    
    /// Текущее состояние
    @Published var currentState: InputTextAreaVM.State = .default
    
    /// Текущая видимость лейбла
    @Published var currentLabelVisibility: InputTextAreaVM.Visibility = .on
    
    /// Текущее заполненное состояние (read-only, основано на тексте)
    @Published public var currentIsFilled: Bool = false
    
    // MARK: - Initialization
    
    init() {
        self.mainInputTextAreaVM = InputTextAreaVM(
            text: "",
            placeholder: "Введите описание...",
            label: "Описание",
            hint: "От 10 до 200 символов",
            leftHint: "Минимум 10",
            rightHint: "Максимум 200",
            hintVariant: .left,
            set: .simple,
            state: .default,
            labelVisibility: .on,
            isFilled: false
        )
        
        currentIsFilled = !mainInputTextAreaVM.text.isEmpty
        
        mainInputTextAreaVM.$text
            .map { !$0.isEmpty }
            .assign(to: \.currentIsFilled, on: self)
            .store(in: &cancellables)
    }
    
    // MARK: - Actions
    
    /// Установить набор элементов
    /// - Parameter set: Новый набор элементов
    func setSet(_ set: InputTextAreaVM.Set) {
        currentSet = set
        updateMainInputTextAreaVM()
    }
    
    /// Установить состояние
    /// - Parameter state: Новое состояние
    func setState(_ state: InputTextAreaVM.State) {
        currentState = state
        updateMainInputTextAreaVM()
    }
    
    /// Установить видимость лейбла
    /// - Parameter visibility: Новая видимость лейбла
    func setLabelVisibility(_ visibility: InputTextAreaVM.Visibility) {
        currentLabelVisibility = visibility
        updateMainInputTextAreaVM()
    }
    
    /// Обновить текст
    /// - Parameter text: Новый текст
    func updateText(_ text: String) {
        currentText = text
        updateMainInputTextAreaVM()
    }
    
    /// Обновить плейсхолдер
    /// - Parameter placeholder: Новый плейсхолдер
    func updatePlaceholder(_ placeholder: String) {
        currentPlaceholder = placeholder
        updateMainInputTextAreaVM()
    }
    
    /// Обновить лейбл
    /// - Parameter label: Новый лейбл
    func updateLabel(_ label: String) {
        currentLabel = label
        updateMainInputTextAreaVM()
    }
    
    /// Обновить подсказку
    /// - Parameter hint: Новая подсказка
    func updateHint(_ hint: String) {
        currentHint = hint
        updateMainInputTextAreaVM()
    }
    
    /// Установить вариант расположения hint
    /// - Parameter variant: Новый вариант расположения hint
    func setHintVariant(_ variant: HintVM.Variant) {
        currentHintVariant = variant
        updateMainInputTextAreaVM()
    }
    
    /// Обновить левый hint
    /// - Parameter hint: Новый левый hint
    func updateLeftHint(_ hint: String) {
        currentLeftHint = hint
        updateMainInputTextAreaVM()
    }
    
    /// Обновить правый hint
    /// - Parameter hint: Новый правый hint
    func updateRightHint(_ hint: String) {
        currentRightHint = hint
        updateMainInputTextAreaVM()
    }
    
    // MARK: - Private Methods
    
    /// Обновить основной компонент InputTextArea
    private func updateMainInputTextAreaVM() {
        if mainInputTextAreaVM.text.isEmpty {
            mainInputTextAreaVM.text = currentText
        }
        
        mainInputTextAreaVM.placeholder = currentPlaceholder
        mainInputTextAreaVM.label = currentLabel.isEmpty ? nil : currentLabel
        mainInputTextAreaVM.hint = currentHint.isEmpty ? nil : currentHint
        mainInputTextAreaVM.leftHint = currentLeftHint.isEmpty ? nil : currentLeftHint
        mainInputTextAreaVM.rightHint = currentRightHint.isEmpty ? nil : currentRightHint
        mainInputTextAreaVM.hintVariant = currentHintVariant
        mainInputTextAreaVM.set = currentSet
        mainInputTextAreaVM.state = currentState
        mainInputTextAreaVM.labelVisibility = currentLabelVisibility
    }
}

