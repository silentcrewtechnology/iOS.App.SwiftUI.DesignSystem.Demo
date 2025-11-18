import SwiftUI
import DesignSystem

// MARK: - Simple Examples View

/// Простые примеры использования компонента Hint
struct HintSimpleExamplesView: View {
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            // Варианты расположения
            variantsSection
            
            // Состояния
            statesSection
            
            // Длинный текст
            longTextSection
        }
    }
    
    // MARK: - Variants Section
    
    private var variantsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Варианты расположения")
                .font(.headline)
                .fontWeight(.semibold)
            
            VStack(alignment: .leading, spacing: 8) {
                HintView(
                    variant: .left,
                    state: .default,
                    leftText: "Левый текст"
                )
                
                HintView(
                    variant: .right,
                    state: .default,
                    rightText: "Правый текст"
                )
                
                HintView(
                    variant: .center,
                    state: .default,
                    centerText: "Центрированный текст"
                )
                
                HintView(
                    variant: .both,
                    state: .default,
                    leftText: "Левый",
                    rightText: "Правый"
                )
            }
        }
    }
    
    // MARK: - States Section
    
    private var statesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Состояния")
                .font(.headline)
                .fontWeight(.semibold)
            
            VStack(alignment: .leading, spacing: 8) {
                HintView(
                    variant: .left,
                    state: .default,
                    leftText: "Состояние по умолчанию"
                )
                
                HintView(
                    variant: .left,
                    state: .active,
                    leftText: "Активное состояние"
                )
                
                HintView(
                    variant: .left,
                    state: .error,
                    leftText: "Состояние ошибки"
                )
                
                HintView(
                    variant: .left,
                    state: .disabled,
                    leftText: "Отключенное состояние"
                )
            }
        }
    }
    
    // MARK: - Long Text Section
    
    private var longTextSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Длинный текст")
                .font(.headline)
                .fontWeight(.semibold)
            
            VStack(alignment: .leading, spacing: 8) {
                HintView(
                    variant: .left,
                    state: .default,
                    leftText: "Это очень длинный текст, который должен быть обрезан или перенесен на новую строку в зависимости от настроек компонента"
                )
                
                HintView(
                    variant: .both,
                    state: .default,
                    leftText: "Длинный левый текст",
                    rightText: "Длинный правый текст"
                )
            }
        }
    }
}

// MARK: - Previews

#Preview("Simple Examples") {
    ScrollView {
        HintSimpleExamplesView()
            .padding()
    }
}
