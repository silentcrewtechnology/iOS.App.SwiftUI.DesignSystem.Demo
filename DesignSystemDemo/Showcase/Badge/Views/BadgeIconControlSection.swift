import SwiftUI
import DesignSystem

// MARK: - Icon Control Section

/// Секция управления иконкой компонента (только для Full набора)
struct BadgeIconControlSection: View {
    @ObservedObject var viewModel: BadgeDemoViewModel
    
    @State private var textInput: String = "star.fill"
    
    var body: some View {
        SectionCard(title: "Иконка (только для Full)") {
            VStack(spacing: 12) {
                // Быстрые иконки
                HStack(spacing: 8) {
                    Text("Быстрые иконки:")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    ForEach(viewModel.availableIcons, id: \.self) { icon in
                        Button {
                            viewModel.applyQuickIcon(icon)
                            textInput = icon
                        } label: {
                            Image(systemName: icon)
                                .font(.title3)
                        }
                        .frame(width: 32, height: 32)
                        .background(
                            Circle()
                                .fill(viewModel.currentIcon == icon ? Color.blue : Color(.systemGray6))
                        )
                        .foregroundColor(viewModel.currentIcon == icon ? .white : .primary)
                    }
                }
                
                // Поле ввода
                HStack(spacing: 8) {
                    TextField("Введите SF Symbol", text: $textInput)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .onSubmit {
                            viewModel.setIcon(textInput)
                        }
                    
                    ApplyButton("Применить") {
                        viewModel.setIcon(textInput)
                    }
                }
                
                // Информация
                Text("Иконка отображается только для набора Full")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .onReceive(viewModel.$currentIcon) { newIcon in
            textInput = newIcon
        }
    }
}

// MARK: - Previews

#Preview("Icon Control Section") {
    BadgeIconControlSection(viewModel: BadgeDemoViewModel())
        .padding()
}
