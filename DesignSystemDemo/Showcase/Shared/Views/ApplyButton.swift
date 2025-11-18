import SwiftUI
import DesignSystem
import Colors

// MARK: - Apply Button

/// Красивая кнопка Apply для демо экрана
struct ApplyButton: View {
    let title: String
    let action: () -> Void
    
    @State private var isPressed = false
    
    init(_ title: String = "Apply", action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 14, weight: .medium))
                
                Text(title)
                    .font(.system(size: 14, weight: .medium))
            }
            .foregroundColor(isPressed ? ChipsColors.SelectedLabel.pressed : ChipsColors.SelectedLabel.default)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(isPressed ? ChipsColors.SelectedBackground.pressed : ChipsColors.SelectedBackground.default)
            )
            .scaleEffect(isPressed ? 0.95 : 1.0)
        }
        .buttonStyle(PlainButtonStyle())
        .onLongPressGesture(minimumDuration: 0, maximumDistance: .infinity, pressing: { pressing in
            withAnimation(.easeInOut(duration: 0.1)) {
                isPressed = pressing
            }
        }, perform: {})
        .accessibilityLabel("Apply changes")
        .accessibilityAddTraits([.isButton])
    }
}

// MARK: - Previews

#Preview("Apply Button") {
    VStack(spacing: 20) {
        ApplyButton("Apply") {
            print("Apply tapped")
        }
        
        ApplyButton("Save") {
            print("Save tapped")
        }
        
        ApplyButton("Update") {
            print("Update tapped")
        }
    }
    .padding()
}
