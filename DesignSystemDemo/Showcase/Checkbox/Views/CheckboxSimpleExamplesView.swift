import SwiftUI
import DesignSystem

struct CheckboxSimpleExamplesView: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 16) {
                CheckboxView(isSelected: false)
                CheckboxView(isSelected: true)
            }
            
            HStack(spacing: 16) {
                CheckboxView(isSelected: false, isDisabled: true)
                CheckboxView(isSelected: true, isDisabled: true)
            }
        }
    }
}
