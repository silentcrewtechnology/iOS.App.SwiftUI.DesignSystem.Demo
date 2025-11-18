import SwiftUI
import DesignSystem

// MARK: - Demo Screen

/// Демонстрационный экран с основным компонентом и секциями управления
struct BadgeDemoScreen: View {
    @StateObject private var viewModel = BadgeDemoViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Заголовок
                    headerSection
                    
                    // Основной компонент демо
                    mainBadgeSection
                    
                    // Секции управления
                    VStack(spacing: 16) {
                        BadgeSizeControlSection(viewModel: viewModel)
                        SetControlSection(viewModel: viewModel)
                        ColorSchemeControlSection(viewModel: viewModel)
                        ValueControlSection(viewModel: viewModel)
                        BadgeIconControlSection(viewModel: viewModel)
                        VisibilityControlSection(viewModel: viewModel)
                    }
                    
                    // Простые примеры
                    BadgeSimpleExamplesView()
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Badge Demo")
        }
    }
    
    // MARK: - Header Section
    
    private var headerSection: some View {
        Text("Демонстрация компонента Badge с различными размерами, наборами и цветовыми схемами")
            .font(.subheadline)
            .foregroundColor(.secondary)
    }
    
    // MARK: - Main Badge Section
    
    private var mainBadgeSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Основной компонент демо")
                .font(.title2)
                .fontWeight(.semibold)
            
            HStack {
                Spacer()
                BadgeView(viewModel: viewModel.mainBadgeVM)
                Spacer()
            }
        }
    }
    
}

// MARK: - Previews

#Preview("Demo Screen") {
    BadgeDemoScreen()
}

#Preview("Light Theme") {
    BadgeDemoScreen()
        .preferredColorScheme(.light)
}

#Preview("Dark Theme") {
    BadgeDemoScreen()
        .preferredColorScheme(.dark)
}
