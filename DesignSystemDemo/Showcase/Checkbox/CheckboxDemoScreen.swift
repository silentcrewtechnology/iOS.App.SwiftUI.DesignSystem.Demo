import SwiftUI
import DesignSystem

// MARK: - Demo Screen

/// Демо экран для компонента Checkbox
struct CheckboxDemoScreen: View {
    @StateObject private var viewModel = CheckboxDemoViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    headerSection
                    mainComponentSection
                    
                    VStack(spacing: 16) {
                        CheckboxStateControlSection(viewModel: viewModel)
                    }
                    
                    simpleExamplesSection
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Checkbox Demo")
        }
    }
    
    // MARK: - Header Section
    
    private var headerSection: some View {
        Text("Демонстрация компонента Checkbox с различными состояниями выбора и отключения")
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
                CheckboxView(viewModel: viewModel.mainCheckboxVM) {
                    print("Checkbox tapped!")
                }
                Spacer()
            }
        }
    }
    
    // MARK: - Simple Examples Section
    
    private var simpleExamplesSection: some View {
        SectionCard(title: "Simple Examples") {
            CheckboxSimpleExamplesView()
        }
    }
}

// MARK: - Previews

#Preview("Light Theme") {
    CheckboxDemoScreen()
        .preferredColorScheme(.light)
}

#Preview("Dark Theme") {
    CheckboxDemoScreen()
        .preferredColorScheme(.dark)
}
