import SwiftUI
import DesignSystem

// MARK: - Button Demo Screen

public struct ButtonDemoScreen: View {
    
    @StateObject private var viewModel = ButtonDemoViewModel()
    
    public var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Заголовок
                    headerSection
                    
                    // Основной компонент демо
                    mainComponentSection
                    
                    // Секции управления
                    VStack(spacing: 16) {
                        ButtonSizeControlSection(viewModel: viewModel)
                        ButtonColorControlSection(viewModel: viewModel)
                        ButtonStateControlSection(viewModel: viewModel)
                        ButtonIconControlSection(viewModel: viewModel)
                        ButtonWidthControlSection(viewModel: viewModel)
                    }
                    
                    // Простые примеры
                    simpleExamplesSection
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Button Demo")
        }
    }
    
    // MARK: - Header Section
    
    private var headerSection: some View {
        Text("Демонстрация компонента Button с различными размерами, цветами и состояниями")
            .font(.subheadline)
            .foregroundColor(.secondary)
    }
    
    // MARK: - Main Component Section
    
    private var mainComponentSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Основной компонент демо")
                .font(.title2)
                .fontWeight(.semibold)
            
            // Если ширина .fill, показываем на всю ширину, иначе центрируем
            if viewModel.mainComponentVM.width == .fill {
                ButtonView(viewModel: viewModel.mainComponentVM)
            } else {
                HStack {
                    Spacer()
                    ButtonView(viewModel: viewModel.mainComponentVM)
                    Spacer()
                }
            }
        }
    }
    
    // MARK: - Simple Examples Section
    
    private var simpleExamplesSection: some View {
        SectionCard(title: "Простые примеры") {
            ButtonSimpleExamplesView()
        }
    }
}

// MARK: - Button Demo ViewModel

@MainActor
class ButtonDemoViewModel: ObservableObject {
    @Published var mainComponentVM: ButtonVM
    
    init() {
        self.mainComponentVM = ButtonVM(
            size: .large,
            color: .accent,
            state: .default,
            title: "Primary Button",
            iconEnabled: false,
            width: .intrinsic
        )
    }
    
    func setSize(_ size: ButtonVM.Size) {
        mainComponentVM.size = size
    }
    
    func setColor(_ color: ButtonVM.ColorScheme) {
        mainComponentVM.color = color
    }
    
    func setState(_ state: ButtonVM.State) {
        mainComponentVM.state = state
    }
    
    func setIconEnabled(_ enabled: Bool) {
        mainComponentVM.iconEnabled = enabled
    }
    
    func setIconSystemName(_ name: String?) {
        mainComponentVM.iconSystemName = name
    }
    
    func setWidth(_ width: ButtonVM.ButtonWidth) {
        mainComponentVM.width = width
    }
}

// MARK: - Button Size Control Section

struct ButtonSizeControlSection: View {
    @ObservedObject var viewModel: ButtonDemoViewModel
    
    @State private var selectedSize: ButtonVM.Size
    
    init(viewModel: ButtonDemoViewModel) {
        self.viewModel = viewModel
        self._selectedSize = State(initialValue: viewModel.mainComponentVM.size)
    }
    
    var body: some View {
        SectionCard(title: "Размер") {
            HStack(spacing: 8) {
                ChipsView(
                    label: "Large",
                    isSelected: selectedSize == .large,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedSize = .large
                    viewModel.setSize(.large)
                }
                
                ChipsView(
                    label: "Small",
                    isSelected: selectedSize == .small,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedSize = .small
                    viewModel.setSize(.small)
                }
                
                Spacer()
            }
        }
        .onReceive(viewModel.mainComponentVM.$size) { newSize in
            selectedSize = newSize
        }
    }
}

// MARK: - Button Color Control Section

struct ButtonColorControlSection: View {
    @ObservedObject var viewModel: ButtonDemoViewModel
    
    @State private var selectedColor: ButtonVM.ColorScheme
    
    init(viewModel: ButtonDemoViewModel) {
        self.viewModel = viewModel
        self._selectedColor = State(initialValue: viewModel.mainComponentVM.color)
    }
    
    var body: some View {
        SectionCard(title: "Цветовая схема") {
            HStack(spacing: 8) {
                ChipsView(
                    label: "Light",
                    isSelected: selectedColor == .light,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedColor = .light
                    viewModel.setColor(.light)
                }
                
                ChipsView(
                    label: "Accent",
                    isSelected: selectedColor == .accent,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedColor = .accent
                    viewModel.setColor(.accent)
                }
                
                Spacer()
            }
        }
        .onReceive(viewModel.mainComponentVM.$color) { newColor in
            selectedColor = newColor
        }
    }
}

// MARK: - Button State Control Section

struct ButtonStateControlSection: View {
    @ObservedObject var viewModel: ButtonDemoViewModel
    
    @State private var selectedState: ButtonVM.State
    
    init(viewModel: ButtonDemoViewModel) {
        self.viewModel = viewModel
        // Фильтруем .pressed, так как это внутреннее состояние
        let initialState = viewModel.mainComponentVM.state
        self._selectedState = State(initialValue: initialState == .pressed ? .default : initialState)
    }
    
    var body: some View {
        SectionCard(title: "Состояние") {
            HStack(spacing: 8) {
                ChipsView(
                    label: "Default",
                    isSelected: selectedState == .default,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedState = .default
                    viewModel.setState(.default)
                }
                
                ChipsView(
                    label: "Disabled",
                    isSelected: selectedState == .disabled,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedState = .disabled
                    viewModel.setState(.disabled)
                }
                
                ChipsView(
                    label: "Loading",
                    isSelected: selectedState == .loading,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedState = .loading
                    viewModel.setState(.loading)
                }
                
                Spacer()
            }
        }
        .onReceive(viewModel.mainComponentVM.$state) { newState in
            // Не обновляем selectedState для .pressed
            if newState != .pressed {
                selectedState = newState
            }
        }
    }
}

// MARK: - Button Icon Control Section

struct ButtonIconControlSection: View {
    @ObservedObject var viewModel: ButtonDemoViewModel
    
    @State private var iconEnabled: Bool
    @State private var selectedIcon: String
    
    private let availableIcons = ["star.fill", "heart.fill", "bolt.fill"]
    
    init(viewModel: ButtonDemoViewModel) {
        self.viewModel = viewModel
        self._iconEnabled = State(initialValue: viewModel.mainComponentVM.iconEnabled)
        self._selectedIcon = State(initialValue: viewModel.mainComponentVM.iconSystemName ?? "star.fill")
    }
    
    var body: some View {
        SectionCard(title: "Иконка") {
            VStack(spacing: 12) {
                // Toggle для включения/выключения иконки
                HStack(spacing: 8) {
                    ChipsView(
                        label: "Icon Off",
                        isSelected: !iconEnabled,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        iconEnabled = false
                        viewModel.setIconEnabled(false)
                    }
                    
                    ChipsView(
                        label: "Icon On",
                        isSelected: iconEnabled,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        iconEnabled = true
                        viewModel.setIconEnabled(true)
                        viewModel.setIconSystemName(selectedIcon)
                    }
                    
                    Spacer()
                }
                
                // Выбор иконки (показываем только если иконка включена)
                if iconEnabled {
                    HStack(spacing: 8) {
                        ForEach(availableIcons, id: \.self) { icon in
                            ChipsView(
                                label: "",
                                isSelected: selectedIcon == icon,
                                isDisabled: false,
                                size: .small,
                                iconMode: .left(systemName: icon)
                            ) {
                                selectedIcon = icon
                                viewModel.setIconSystemName(icon)
                            }
                        }
                        
                        Spacer()
                    }
                }
            }
        }
        .onReceive(viewModel.mainComponentVM.$iconEnabled) { newEnabled in
            iconEnabled = newEnabled
        }
        .onReceive(viewModel.mainComponentVM.$iconSystemName) { newIcon in
            if let newIcon = newIcon {
                selectedIcon = newIcon
            }
        }
    }
}

// MARK: - Button Width Control Section

struct ButtonWidthControlSection: View {
    @ObservedObject var viewModel: ButtonDemoViewModel
    
    @State private var selectedWidth: ButtonVM.ButtonWidth
    
    init(viewModel: ButtonDemoViewModel) {
        self.viewModel = viewModel
        self._selectedWidth = State(initialValue: viewModel.mainComponentVM.width)
    }
    
    var body: some View {
        SectionCard(title: "Ширина") {
            HStack(spacing: 8) {
                ChipsView(
                    label: "Intrinsic",
                    isSelected: selectedWidth == .intrinsic,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedWidth = .intrinsic
                    viewModel.setWidth(.intrinsic)
                }
                
                ChipsView(
                    label: "Fill",
                    isSelected: selectedWidth == .fill,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedWidth = .fill
                    viewModel.setWidth(.fill)
                }
                
                Spacer()
            }
        }
        .onReceive(viewModel.mainComponentVM.$width) { newWidth in
            selectedWidth = newWidth
        }
    }
}

// MARK: - Button Simple Examples View

struct ButtonSimpleExamplesView: View {
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Простые примеры")
                .font(.title2)
                .fontWeight(.semibold)
            
            // Размеры
            VStack(alignment: .leading, spacing: 12) {
                Text("Размеры")
                    .font(.headline)
                
                HStack(spacing: 16) {
                    VStack(spacing: 8) {
                        ButtonView(
                            title: "Large Button",
                            size: .large,
                            color: .accent,
                            state: .default
                        )
                        Text("Large")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    VStack(spacing: 8) {
                        ButtonView(
                            title: "Small Button",
                            size: .small,
                            color: .accent,
                            state: .default
                        )
                        Text("Small")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
            
            // Цвета
            VStack(alignment: .leading, spacing: 12) {
                Text("Цветовые схемы")
                    .font(.headline)
                
                HStack(spacing: 16) {
                    VStack(spacing: 8) {
                        ButtonView(
                            title: "Accent",
                            size: .large,
                            color: .accent,
                            state: .default
                        )
                        Text("Accent")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    VStack(spacing: 8) {
                        ButtonView(
                            title: "Light",
                            size: .large,
                            color: .light,
                            state: .default
                        )
                        Text("Light")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
            
            // Состояния
            VStack(alignment: .leading, spacing: 12) {
                Text("Состояния")
                    .font(.headline)
                
                HStack(spacing: 16) {
                    VStack(spacing: 8) {
                        ButtonView(
                            title: "Disabled",
                            size: .large,
                            color: .accent,
                            state: .disabled
                        )
                        Text("Disabled")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    VStack(spacing: 8) {
                        ButtonView(
                            title: "Loading",
                            size: .large,
                            color: .accent,
                            state: .loading
                        )
                        Text("Loading")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
            
            // С иконками
            VStack(alignment: .leading, spacing: 12) {
                Text("С иконками")
                    .font(.headline)
                
                HStack(spacing: 16) {
                    VStack(spacing: 8) {
                        ButtonView(
                            title: "With Icon",
                            size: .large,
                            color: .accent,
                            state: .default,
                            iconEnabled: true,
                            iconSystemName: "star.fill"
                        )
                        Text("Large + Icon")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    VStack(spacing: 8) {
                        ButtonView(
                            title: "With Icon",
                            size: .small,
                            color: .accent,
                            state: .default,
                            iconEnabled: true,
                            iconSystemName: "heart.fill"
                        )
                        Text("Small + Icon")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
            
            // Ширина
            VStack(alignment: .leading, spacing: 12) {
                Text("Ширина")
                    .font(.headline)
                
                VStack(spacing: 16) {
                    VStack(spacing: 8) {
                        ButtonView(
                            title: "Intrinsic Width",
                            size: .large,
                            color: .accent,
                            state: .default,
                            width: .intrinsic
                        )
                        Text("Intrinsic")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    
                    VStack(spacing: 8) {
                        ButtonView(
                            title: "Fill Width",
                            size: .large,
                            color: .accent,
                            state: .default,
                            width: .fill
                        )
                        Text("Fill")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .padding()
    }
}

// MARK: - Previews

#Preview("Button Demo") {
    ButtonDemoScreen()
}

#Preview("Light Theme") {
    ButtonDemoScreen()
        .preferredColorScheme(.light)
}

#Preview("Dark Theme") {
    ButtonDemoScreen()
        .preferredColorScheme(.dark)
}
