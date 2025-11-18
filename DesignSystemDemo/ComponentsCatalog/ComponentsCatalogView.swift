import SwiftUI
import DesignSystem

// MARK: - Components Catalog View

/// Каталог компонентов дизайн-системы
struct ComponentsCatalogView: View {
    
    var body: some View {
        List {
            NavigationLink(destination: ChipsDemoScreen()) {
                ComponentCatalogCell(
                    icon: "square.grid.2x2",
                    title: "Chips",
                    description: "Интерактивные элементы с поддержкой состояний"
                )
            }
            
            NavigationLink(destination: BadgeDemoScreen()) {
                ComponentCatalogCell(
                    icon: "circle.fill",
                    title: "Badge",
                    description: "Числовые бейджи и индикаторы"
                )
            }
            
            NavigationLink(destination: CheckboxDemoScreen()) {
                ComponentCatalogCell(
                    icon: "checkmark.square",
                    title: "Checkbox",
                    description: "Компонент для выбора опций"
                )
            }
            
            NavigationLink(destination: RadioDemoScreen()) {
                ComponentCatalogCell(
                    icon: "circle",
                    title: "Radio",
                    description: "Радио-кнопка для выбора одной опции"
                )
            }
            
            NavigationLink(destination: LoaderDemoScreen()) {
                ComponentCatalogCell(
                    icon: "arrow.clockwise",
                    title: "Loader",
                    description: "Анимированный спиннер с дугой 270°"
                )
            }
            
            NavigationLink(destination: ButtonDemoScreen()) {
                ComponentCatalogCell(
                    icon: "button.programmable",
                    title: "Button",
                    description: "Интерактивные кнопки с поддержкой состояний и иконок"
                )
            }
            
            NavigationLink(destination: HintDemoScreen()) {
                ComponentCatalogCell(
                    icon: "text.bubble",
                    title: "Hint",
                    description: "Вспомогательный текстовый компонент для подсказок"
                )
            }
            
            NavigationLink(destination: InputDemoScreen()) {
                ComponentCatalogCell(
                    icon: "textfield",
                    title: "Input",
                    description: "Поле ввода текста с неоморфным дизайном"
                )
            }
            
            NavigationLink(destination: InputTextAreaDemoScreen()) {
                ComponentCatalogCell(
                    icon: "text.justify",
                    title: "InputTextArea",
                    description: "Многострочное поле ввода с автоматическим увеличением высоты"
                )
            }
        }
        .navigationTitle("Components")
        .navigationBarTitleDisplayMode(.large)
    }
}

// MARK: - Component Catalog Cell

struct ComponentCatalogCell: View {
    let icon: String
    let title: String
    let description: String
    
    var body: some View {
        HStack(spacing: 16) {
            // Иконка в круге
            ZStack {
                Circle()
                    .fill(Color.blue.opacity(0.1))
                    .frame(width: 48, height: 48)
                
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(.blue)
            }
            
            // Контент
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
            
            Spacer()
        }
        .padding(.vertical, 4)
    }
}

// MARK: - Previews

#Preview("Components Catalog") {
    NavigationView {
        ComponentsCatalogView()
    }
}

#Preview("Component Cell") {
    ComponentCatalogCell(
        icon: "square.grid.2x2",
        title: "Chips",
        description: "Интерактивные элементы с поддержкой состояний"
    )
    .padding()
}
