import SwiftUI
import DesignSystem

// MARK: - Simple Examples View

/// Простые примеры использования компонента Badge
struct BadgeSimpleExamplesView: View {
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Простые примеры")
                .font(.title2)
                .fontWeight(.semibold)
            
            VStack(alignment: .leading, spacing: 16) {
                // Simple badges
                exampleSection(
                    title: "Simple (индикаторы)",
                    description: "Простое отображение индикаторов без текста"
                ) {
                    HStack(spacing: 12) {
                        BadgeView(set: .simple, colorScheme: .natural)
                        BadgeView(set: .simple, colorScheme: .accent)
                        BadgeView(set: .simple, colorScheme: .accentBrand)
                        BadgeView(set: .simple, colorScheme: .accentInfo)
                    }
                }
                
                // Basic badges
                exampleSection(
                    title: "Basic (числовые)",
                    description: "Отображение числовых значений"
                ) {
                    HStack(spacing: 12) {
                        BadgeView(set: .basic, colorScheme: .natural, value: 1)
                        BadgeView(set: .basic, colorScheme: .accent, value: 5)
                        BadgeView(set: .basic, colorScheme: .accentBrand, value: 99)
                        BadgeView(set: .basic, colorScheme: .accentInfo, value: 100)
                    }
                }
                
                // Full badges
                exampleSection(
                    title: "Full (с иконками)",
                    description: "Числовые значения с иконками"
                ) {
                    HStack(spacing: 12) {
                        BadgeView(set: .full, colorScheme: .natural, value: 3, iconSystemName: "star.fill")
                        BadgeView(set: .full, colorScheme: .accent, value: 7, iconSystemName: "heart.fill")
                        BadgeView(set: .full, colorScheme: .accentBrand, value: 12, iconSystemName: "bell.fill")
                        BadgeView(set: .full, colorScheme: .accentInfo, value: 25, iconSystemName: "star.fill")
                    }
                }
                
                // Size comparison
                exampleSection(
                    title: "Размеры",
                    description: "Сравнение размеров Small и Large"
                ) {
                    VStack(alignment: .leading, spacing: 12) {
                        HStack(spacing: 12) {
                            Text("Small:")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            BadgeView(size: .small, set: .simple, colorScheme: .natural)
                            BadgeView(size: .small, set: .basic, colorScheme: .natural, value: 5)
                            BadgeView(size: .small, set: .full, colorScheme: .natural, value: 3, iconSystemName: "star.fill")
                        }
                        
                        HStack(spacing: 12) {
                            Text("Large:")
                                .font(.caption)
                                .foregroundColor(.secondary)
                            BadgeView(size: .large, set: .simple, colorScheme: .natural)
                            BadgeView(size: .large, set: .basic, colorScheme: .natural, value: 5)
                            BadgeView(size: .large, set: .full, colorScheme: .natural, value: 3, iconSystemName: "star.fill")
                        }
                    }
                }
                
                // Real-world examples
                exampleSection(
                    title: "Примеры использования",
                    description: "Типичные сценарии применения"
                ) {
                    VStack(alignment: .leading, spacing: 16) {
                        // Notification badge
                        HStack {
                            Image(systemName: "bell")
                                .foregroundColor(.primary)
                            Text("Уведомления")
                                .foregroundColor(.primary)
                            Spacer()
                            BadgeView(set: .basic, colorScheme: .accent, value: 3)
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                        
                        // Message count
                        HStack {
                            Image(systemName: "message")
                                .foregroundColor(.primary)
                            Text("Сообщения")
                                .foregroundColor(.primary)
                            Spacer()
                            BadgeView(set: .full, colorScheme: .accentBrand, value: 12, iconSystemName: "message.fill")
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                        
                        // Status indicator
                        HStack {
                            Image(systemName: "circle.fill")
                                .foregroundColor(.green)
                            Text("Онлайн")
                                .foregroundColor(.primary)
                            Spacer()
                            BadgeView(set: .simple, colorScheme: .accentInfo)
                        }
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                    }
                }
            }
        }
        .padding()
    }
    
    // MARK: - Helper Methods
    
    @ViewBuilder
    private func exampleSection<Content: View>(
        title: String,
        description: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundColor(.primary)
            
            Text(description)
                .font(.caption)
                .foregroundColor(.secondary)
            
            content()
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 1)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color(.systemGray5), lineWidth: 1)
        )
    }
}

// MARK: - Previews

#Preview("Simple Examples") {
    ScrollView {
        BadgeSimpleExamplesView()
    }
    .background(Color(.systemGroupedBackground))
}

#Preview("Light Theme") {
    ScrollView {
        BadgeSimpleExamplesView()
    }
    .background(Color(.systemGroupedBackground))
    .preferredColorScheme(.light)
}

#Preview("Dark Theme") {
    ScrollView {
        BadgeSimpleExamplesView()
    }
    .background(Color(.systemGroupedBackground))
    .preferredColorScheme(.dark)
}
