import SwiftUI
import DesignSystem

// MARK: - Demo Screen

/// Демонстрационный экран с основным Hint и секциями управления
struct HintDemoScreen: View {
    @StateObject private var viewModel = HintDemoViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Заголовок
                    headerSection
                    
                    // Основной Hint демо
                    mainHintSection
                    
                    // Секции управления
                    VStack(spacing: 16) {
                        VariantControlSection(viewModel: viewModel)
                        HintStateControlSection(viewModel: viewModel)
                        TextControlSection(viewModel: viewModel)
                    }
                    
                    // Простые примеры
                    simpleExamplesSection
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Hint Demo")
        }
    }
    
    // MARK: - Header Section
    
    private var headerSection: some View {
        Text("Демонстрация компонента Hint для отображения вспомогательного текста")
            .font(.subheadline)
            .foregroundColor(.secondary)
    }
    
    // MARK: - Main Hint Section
    
    private var mainHintSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Основной Hint демо")
                .font(.title2)
                .fontWeight(.semibold)
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Пример использования:")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                HintView(viewModel: viewModel.mainHintVM)
            }
        }
    }
    
    // MARK: - Simple Examples Section
    
    private var simpleExamplesSection: some View {
        SectionCard(title: "Простые примеры") {
            HintSimpleExamplesView()
        }
    }
    
}

// MARK: - Previews

#Preview("Demo Screen") {
    HintDemoScreen()
}

#Preview("Light Theme") {
    HintDemoScreen()
        .preferredColorScheme(.light)
}

#Preview("Dark Theme") {
    HintDemoScreen()
        .preferredColorScheme(.dark)
}
