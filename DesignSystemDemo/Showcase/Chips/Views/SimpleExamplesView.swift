import SwiftUI
import DesignSystem

// MARK: - Simple Examples View

/// Представление простых примеров использования Chips
struct SimpleExamplesView: View {
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Смотри в коде")
                .font(.caption)
                .foregroundColor(.secondary)
            
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 12) {
                // Small / None / Label Off (Selected Off/On)
                ChipsView(
                    label: nil,
                    isSelected: false,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                )
                
                ChipsView(
                    label: nil,
                    isSelected: true,
                    isDisabled: false,
                    size: .small,
                    iconMode: .none
                )
                
                // Large / Left icon / Label On (Selected Off/On)
                ChipsView(
                    label: "Favorites",
                    isSelected: false,
                    isDisabled: false,
                    size: .large,
                    iconMode: .left(systemName: "star.fill")
                )
                
                ChipsView(
                    label: "Favorites",
                    isSelected: true,
                    isDisabled: false,
                    size: .large,
                    iconMode: .left(systemName: "star.fill")
                )
                
                // Large / Right icon / Label On / Disabled
                ChipsView(
                    label: "Disabled",
                    isSelected: false,
                    isDisabled: true,
                    size: .large,
                    iconMode: .right(systemName: "heart.fill")
                )
                
                ChipsView(
                    label: "Disabled",
                    isSelected: true,
                    isDisabled: true,
                    size: .large,
                    iconMode: .right(systemName: "heart.fill")
                )
            }
        }
    }
}

// MARK: - Previews

#Preview("Simple Examples") {
    SimpleExamplesView()
        .padding()
}
