import SwiftUI
import DesignSystem

// MARK: - Demo Screen

/// Демонстрационный экран с основным чипом и секциями управления
struct ChipsDemoScreen: View {
    @StateObject private var viewModel = ChipsDemoViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Заголовок
                    headerSection
                    
                    // Основной чип демо
                    mainChipSection
                    
                    // Секции управления
                    VStack(spacing: 16) {
                        SizeControlSection(viewModel: viewModel)
                        IconControlSection(viewModel: viewModel)
                        ChipsStateControlSection(viewModel: viewModel)
                        LabelControlSection(viewModel: viewModel)
                    }
                    
                    // Простые примеры
                    simpleExamplesSection
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Chips Demo")
        }
    }
    
    // MARK: - Header Section
    
    private var headerSection: some View {
        Text("Демонстрация компонента с анимацией нажатия и различными состояниями")
            .font(.subheadline)
            .foregroundColor(.secondary)
    }
    
    // MARK: - Main Chip Section
    
    private var mainChipSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Основной чип демо")
                .font(.title2)
                .fontWeight(.semibold)
            
            HStack {
                Spacer()
                ChipsView(viewModel: viewModel.mainChipVM) {
                    // Обработчик нажатий для основного чипа
                    viewModel.toggleMainChipSelected()
                }
                Spacer()
            }
        }
    }
    
    // MARK: - Simple Examples Section
    
    private var simpleExamplesSection: some View {
        SectionCard(title: "Простые примеры") {
            SimpleExamplesView()
        }
    }
    
}

// MARK: - Previews

#Preview("Demo Screen") {
    ChipsDemoScreen()
}

#Preview("Light Theme") {
    ChipsDemoScreen()
        .preferredColorScheme(.light)
}

#Preview("Dark Theme") {
    ChipsDemoScreen()
        .preferredColorScheme(.dark)
}
