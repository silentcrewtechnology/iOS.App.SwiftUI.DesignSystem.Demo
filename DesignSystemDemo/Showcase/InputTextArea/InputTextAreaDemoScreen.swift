import SwiftUI
import DesignSystem

// MARK: - Demo Screen

/// Демонстрационный экран с InputTextArea и секциями управления
struct InputTextAreaDemoScreen: View {
    @StateObject private var viewModel = InputTextAreaDemoViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    headerSection
                    mainComponentSection
                    
                    VStack(spacing: 16) {
                        InputTextAreaSetControlSection(viewModel: viewModel)
                        InputTextAreaStateControlSection(viewModel: viewModel)
                        InputTextAreaLabelVisibilityControlSection(viewModel: viewModel)
                        InputTextAreaTextControlSection(viewModel: viewModel)
                        InputTextAreaFilledControlSection(viewModel: viewModel)
                        InputTextAreaHintControlSection(viewModel: viewModel)
                    }
                    
                    simpleExamplesSection
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("InputTextArea Demo")
        }
    }
    
    // MARK: - Header
    
    private var headerSection: some View {
        Text("Демонстрация нового компонента InputTextArea с поддержкой многострочного ввода и динамического роста по высоте.")
            .font(.subheadline)
            .foregroundColor(.secondary)
    }
    
    // MARK: - Main Component
    
    private var mainComponentSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Основной InputTextArea")
                .font(.title2)
                .fontWeight(.semibold)
            
            InputTextAreaView(viewModel: viewModel.mainInputTextAreaVM)
        }
    }
    
    // MARK: - Simple Examples
    
    private var simpleExamplesSection: some View {
        SectionCard(title: "Простые примеры") {
            InputTextAreaSimpleExamplesView()
        }
    }
}

// MARK: - Previews

#Preview("Demo Screen") {
    InputTextAreaDemoScreen()
}

#Preview("Light Theme") {
    InputTextAreaDemoScreen()
        .preferredColorScheme(.light)
}

#Preview("Dark Theme") {
    InputTextAreaDemoScreen()
        .preferredColorScheme(.dark)
}

