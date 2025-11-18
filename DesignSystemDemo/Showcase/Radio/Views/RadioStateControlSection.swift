import SwiftUI
import DesignSystem

struct RadioStateControlSection: View {
    @ObservedObject var viewModel: RadioDemoViewModel
    
    var body: some View {
        SectionCard(title: "Состояние") {
            VStack(spacing: 12) {
                HStack {
                    Toggle("Selected", isOn: $viewModel.currentIsSelected)
                        .font(.subheadline)
                        .onChange(of: viewModel.currentIsSelected) { _, newValue in
                            viewModel.setSelected(newValue)
                        }
                    
                    Spacer()
                    
                    Toggle("Disabled", isOn: $viewModel.currentIsDisabled)
                        .font(.subheadline)
                        .onChange(of: viewModel.currentIsDisabled) { _, newValue in
                            viewModel.setDisabled(newValue)
                        }
                }
            }
        }
    }
}

