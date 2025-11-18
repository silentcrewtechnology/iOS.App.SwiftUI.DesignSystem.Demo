import SwiftUI
import DesignSystem

// MARK: - Demo Screen

/// Демонстрационный экран с основным Input и секциями управления
struct InputDemoScreen: View {
    @StateObject private var viewModel = InputDemoViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Заголовок
                    headerSection
                    
                    // Основной Input демо
                    mainInputSection
                    
                    // Секции управления
                    VStack(spacing: 16) {
                        InputSetControlSection(viewModel: viewModel)
                        InputStateControlSection(viewModel: viewModel)
                        LabelVisibilityControlSection(viewModel: viewModel)
                        InputTextControlSection(viewModel: viewModel)
                        FilledControlSection(viewModel: viewModel)
                        HintControlSection(viewModel: viewModel)
                    }
                    
                    // Простые примеры
                    simpleExamplesSection
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Input Demo")
        }
    }
    
    // MARK: - Header Section
    
    private var headerSection: some View {
        Text("Демонстрация компонента Input с неоморфным дизайном и различными состояниями")
            .font(.subheadline)
            .foregroundColor(.secondary)
    }
    
    // MARK: - Main Input Section
    
    private var mainInputSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Основной Input демо")
                .font(.title2)
                .fontWeight(.semibold)
            
            InputView(viewModel: viewModel.mainInputVM)
        }
    }
    
    // MARK: - Simple Examples Section
    
    private var simpleExamplesSection: some View {
        SectionCard(title: "Простые примеры") {
            InputSimpleExamplesView()
        }
    }
}

// MARK: - Previews

#Preview("Demo Screen") {
    InputDemoScreen()
}

#Preview("Light Theme") {
    InputDemoScreen()
        .preferredColorScheme(.light)
}

#Preview("Dark Theme") {
    InputDemoScreen()
        .preferredColorScheme(.dark)
}
