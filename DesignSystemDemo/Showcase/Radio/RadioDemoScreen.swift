import SwiftUI
import DesignSystem

// MARK: - Demo Screen

/// Демо экран для компонента Radio
struct RadioDemoScreen: View {
    @StateObject private var viewModel = RadioDemoViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    headerSection
                    mainComponentSection
                    
                    VStack(spacing: 16) {
                        RadioStateControlSection(viewModel: viewModel)
                    }
                    
                    simpleExamplesSection
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Radio Demo")
        }
    }
    
    // MARK: - Header Section
    
    private var headerSection: some View {
        Text("Демонстрация компонента Radio с различными состояниями выбора и отключения")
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
                RadioView(viewModel: viewModel.mainRadioVM) {
                    print("Radio tapped!")
                }
                Spacer()
            }
        }
    }
    
    // MARK: - Simple Examples Section
    
    private var simpleExamplesSection: some View {
        SectionCard(title: "Simple Examples") {
            RadioSimpleExamplesView()
        }
    }
}

// MARK: - Previews

#Preview("Light Theme") {
    RadioDemoScreen()
        .preferredColorScheme(.light)
}

#Preview("Dark Theme") {
    RadioDemoScreen()
        .preferredColorScheme(.dark)
}

