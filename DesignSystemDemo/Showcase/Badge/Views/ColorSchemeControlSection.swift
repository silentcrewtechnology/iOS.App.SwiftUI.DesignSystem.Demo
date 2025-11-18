import SwiftUI
import DesignSystem

// MARK: - Color Scheme Control Section

/// Секция управления цветовой схемой компонента
struct ColorSchemeControlSection: View {
    @ObservedObject var viewModel: BadgeDemoViewModel
    
    // Локальное состояние для отслеживания изменений
    @State private var selectedColorScheme: BadgeVM.ColorScheme
    
    init(viewModel: BadgeDemoViewModel) {
        self.viewModel = viewModel
        self._selectedColorScheme = State(initialValue: viewModel.mainBadgeVM.colorScheme)
    }
    
    var body: some View {
        SectionCard(title: "Цветовая схема") {
            VStack(spacing: 8) {
                HStack(spacing: 8) {
                    ChipsView(
                        label: "Natural",
                        isSelected: selectedColorScheme == .natural,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        selectedColorScheme = .natural
                        viewModel.setColorScheme(.natural)
                    }
                    
                    ChipsView(
                        label: "Accent",
                        isSelected: selectedColorScheme == .accent,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        selectedColorScheme = .accent
                        viewModel.setColorScheme(.accent)
                    }
                    
                    Spacer()
                }
                
                HStack(spacing: 8) {
                    ChipsView(
                        label: "Accent Brand",
                        isSelected: selectedColorScheme == .accentBrand,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        selectedColorScheme = .accentBrand
                        viewModel.setColorScheme(.accentBrand)
                    }
                    
                    ChipsView(
                        label: "Accent Info",
                        isSelected: selectedColorScheme == .accentInfo,
                        isDisabled: false,
                        size: .small,
                        iconMode: .none
                    ) {
                        selectedColorScheme = .accentInfo
                        viewModel.setColorScheme(.accentInfo)
                    }
                    
                    Spacer()
                }
            }
        }
        .onReceive(viewModel.mainBadgeVM.$colorScheme) { newColorScheme in
            selectedColorScheme = newColorScheme
        }
    }
}

// MARK: - Previews

#Preview("Color Scheme Control Section") {
    ColorSchemeControlSection(viewModel: BadgeDemoViewModel())
        .padding()
}
