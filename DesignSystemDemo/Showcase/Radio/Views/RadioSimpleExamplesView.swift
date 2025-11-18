import SwiftUI
import DesignSystem

struct RadioSimpleExamplesView: View {
    var body: some View {
        VStack(spacing: 16) {
            HStack(spacing: 16) {
                RadioView(isSelected: false)
                RadioView(isSelected: true)
            }
            
            HStack(spacing: 16) {
                RadioView(isSelected: false, isDisabled: true)
                RadioView(isSelected: true, isDisabled: true)
            }
        }
    }
}

