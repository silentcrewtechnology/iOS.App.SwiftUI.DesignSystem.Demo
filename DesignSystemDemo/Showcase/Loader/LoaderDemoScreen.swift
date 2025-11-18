import SwiftUI
import DesignSystem

// MARK: - Demo Screen

/// Демо экран для компонента Loader
struct LoaderDemoScreen: View {
    @StateObject private var viewModel = LoaderDemoViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Заголовок
                    headerSection
                    
                    // Основной компонент демо
                    mainComponentSection
                    
                    // Секции управления
                    VStack(spacing: 16) {
                        LoaderSizeControlSection(viewModel: viewModel)
                        LoaderColorControlSection(viewModel: viewModel)
                        LoaderControlSection(viewModel: viewModel)
                        LoaderSpeedControlSection(viewModel: viewModel)
                    }
                    
                    // Простые примеры
                    simpleExamplesSection
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Loader Demo")
        }
    }
    
    // MARK: - Header Section
    
    private var headerSection: some View {
        Text("Демонстрация компонента Loader с анимацией вращения и различными размерами")
            .font(.subheadline)
            .foregroundColor(.secondary)
    }
    
    // MARK: - Main Component Section
    
    private var mainComponentSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Основной компонент демо")
                .font(.title2)
                .fontWeight(.semibold)
            
            HStack {
                Spacer()
                LoaderView(viewModel: viewModel.mainComponentVM)
                Spacer()
            }
        }
    }
    
    // MARK: - Simple Examples Section
    
    private var simpleExamplesSection: some View {
        SectionCard(title: "Простые примеры") {
            LoaderSimpleExamplesView()
        }
    }
}

// MARK: - Loader Size Control Section

struct LoaderSizeControlSection: View {
    @ObservedObject var viewModel: LoaderDemoViewModel
    
    // Локальное состояние для отслеживания изменений
    @State private var selectedSize: LoaderVM.Size
    
    init(viewModel: LoaderDemoViewModel) {
        self.viewModel = viewModel
        self._selectedSize = State(initialValue: viewModel.mainComponentVM.size)
    }
    
    var body: some View {
        SectionCard(title: "Размер") {
            HStack(spacing: 8) {
                ChipsView(
                    label: "S",
                    isSelected: selectedSize == .s,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedSize = .s
                    viewModel.setSize(.s)
                }
                
                ChipsView(
                    label: "M",
                    isSelected: selectedSize == .m,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedSize = .m
                    viewModel.setSize(.m)
                }
                
                ChipsView(
                    label: "L",
                    isSelected: selectedSize == .l,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedSize = .l
                    viewModel.setSize(.l)
                }
                
                ChipsView(
                    label: "XL",
                    isSelected: selectedSize == .xl,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                ) {
                    selectedSize = .xl
                    viewModel.setSize(.xl)
                }
                
                Spacer()
            }
        }
        .onReceive(viewModel.mainComponentVM.$size) { newSize in
            selectedSize = newSize
        }
    }
}

// MARK: - Loader Color Control Section

struct LoaderColorControlSection: View {
    @ObservedObject var viewModel: LoaderDemoViewModel
    
    // Локальное состояние для отслеживания изменений
    @State private var selectedColor: LoaderVM.ColorScheme
    
    init(viewModel: LoaderDemoViewModel) {
        self.viewModel = viewModel
        self._selectedColor = State(initialValue: viewModel.mainComponentVM.color)
    }
    
    var body: some View {
        SectionCard(title: "Цветовая схема") {
            VStack(spacing: 8) {
                HStack(spacing: 8) {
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
                    
                    ChipsView(
                        label: "Main",
                        isSelected: selectedColor == .main,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        selectedColor = .main
                        viewModel.setColor(.main)
                    }
                    
                    ChipsView(
                        label: "Disabled",
                        isSelected: selectedColor == .disabled,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        selectedColor = .disabled
                        viewModel.setColor(.disabled)
                    }
                    
                    Spacer()
                }
                
                HStack(spacing: 8) {
                    ChipsView(
                        label: "Primary",
                        isSelected: selectedColor == .primary,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        selectedColor = .primary
                        viewModel.setColor(.primary)
                    }
                    
                    ChipsView(
                        label: "Custom",
                        isSelected: selectedColor == .custom,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        selectedColor = .custom
                        viewModel.setColor(.custom)
                    }
                    
                    Spacer()
                }
                
                if viewModel.mainComponentVM.color == .custom {
                    HStack {
                        Text("Custom Color:")
                            .font(.subheadline)
                            .foregroundColor(.primary)
                        
                        Spacer()
                        
                        ColorPicker("", selection: Binding(
                            get: { viewModel.mainComponentVM.customColor ?? .blue },
                            set: { viewModel.setCustomColor($0) }
                        ))
                        .frame(width: 50, height: 30)
                    }
                }
            }
        }
        .onReceive(viewModel.mainComponentVM.$color) { newColor in
            selectedColor = newColor
        }
    }
}

// MARK: - Loader Control Section

struct LoaderControlSection: View {
    @ObservedObject var viewModel: LoaderDemoViewModel
    
    var body: some View {
        SectionCard(title: "Управление") {
            HStack(spacing: 16) {
                Button(action: {
                    viewModel.start()
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: "play.fill")
                            .font(.system(size: 14, weight: .medium))
                        
                        Text("Start")
                            .font(.system(size: 14, weight: .medium))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.green)
                    )
                }
                .buttonStyle(PlainButtonStyle())
                
                Button(action: {
                    viewModel.pause()
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: "pause.fill")
                            .font(.system(size: 14, weight: .medium))
                        
                        Text("Pause")
                            .font(.system(size: 14, weight: .medium))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.orange)
                    )
                }
                .buttonStyle(PlainButtonStyle())
                
                Button(action: {
                    viewModel.stop()
                }) {
                    HStack(spacing: 6) {
                        Image(systemName: "stop.fill")
                            .font(.system(size: 14, weight: .medium))
                        
                        Text("Stop")
                            .font(.system(size: 14, weight: .medium))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color.red)
                    )
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
    }
}

// MARK: - Loader Speed Control Section

struct LoaderSpeedControlSection: View {
    @ObservedObject var viewModel: LoaderDemoViewModel
    
    // Локальное состояние для отслеживания изменений
    @State private var selectedSpeed: Double
    
    init(viewModel: LoaderDemoViewModel) {
        self.viewModel = viewModel
        self._selectedSpeed = State(initialValue: viewModel.mainComponentVM.speed)
    }
    
    var body: some View {
        SectionCard(title: "Скорость") {
            VStack(spacing: 16) {
                HStack {
                    Text("Speed: \(String(format: "%.1f", viewModel.mainComponentVM.speed))x")
                        .font(.subheadline)
                        .foregroundColor(.primary)
                    
                    Spacer()
                }
                
                HStack(spacing: 8) {
                    ForEach([0.5, 1.0, 1.5, 2.0], id: \.self) { speed in
                        ChipsView(
                            label: "\(String(format: "%.1f", speed))x",
                            isSelected: selectedSpeed == speed,
                            isDisabled: false,
                            size: .small,
                            iconMode: .none
                        ) {
                            selectedSpeed = speed
                            viewModel.setSpeed(speed)
                        }
                    }
                    
                    Spacer()
                }
            }
        }
        .onReceive(viewModel.mainComponentVM.$speed) { newSpeed in
            selectedSpeed = newSpeed
        }
    }
}

// MARK: - Loader Simple Examples View

struct LoaderSimpleExamplesView: View {
    
    // ViewModels для автоматического запуска анимации
    @StateObject private var accentLoaderVM = LoaderVM(size: .m, color: .accent)
    @StateObject private var disabledLoaderVM = LoaderVM(size: .l, color: .disabled)
    @StateObject private var primaryLoaderVM = LoaderVM(size: .xl, color: .primary)
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Простые примеры")
                .font(.title2)
                .fontWeight(.semibold)
            
            HStack(spacing: 40) {
                VStack(spacing: 8) {
                    LoaderView(viewModel: accentLoaderVM)
                    Text("Accent")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                VStack(spacing: 8) {
                    LoaderView(viewModel: disabledLoaderVM)
                    Text("Disabled")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                VStack(spacing: 8) {
                    LoaderView(viewModel: primaryLoaderVM)
                    Text("Primary")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding()
        .onAppear {
            // Автоматически запускаем все лоадеры при появлении
            accentLoaderVM.start()
            disabledLoaderVM.start()
            primaryLoaderVM.start()
        }
    }
}

// MARK: - Previews

#Preview("Loader Demo") {
    LoaderDemoScreen()
}

#Preview("Light Theme") {
    LoaderDemoScreen()
        .preferredColorScheme(.light)
}

#Preview("Dark Theme") {
    LoaderDemoScreen()
        .preferredColorScheme(.dark)
}
