import SwiftUI
import DesignSystem

// MARK: - Demo ViewModel

/// ViewModel для демо экрана Loader
@MainActor
final class LoaderDemoViewModel: ObservableObject {
    
    // MARK: - Published Properties
    
    @Published var mainComponentVM: LoaderVM
    
    // MARK: - Initialization
    
    init() {
        self.mainComponentVM = LoaderVM(
            size: .m,
            color: .accent,
            customColor: nil,
            speed: 1.0
        )
    }
    
    // MARK: - Actions
    
    func setSize(_ size: LoaderVM.Size) {
        mainComponentVM.size = size
    }
    
    func setColor(_ color: LoaderVM.ColorScheme) {
        mainComponentVM.color = color
    }
    
    func setCustomColor(_ color: Color) {
        mainComponentVM.customColor = color
    }
    
    func setSpeed(_ speed: Double) {
        mainComponentVM.speed = speed
    }
    
    func start() {
        mainComponentVM.start()
    }
    
    func pause() {
        mainComponentVM.pause()
    }
    
    func stop() {
        mainComponentVM.stop()
    }
}
