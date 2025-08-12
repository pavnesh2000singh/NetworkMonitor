import Network
import UIKit

/// NetworkMonitor
/// Monitors internet connectivity in your app and shows an alert until reconnected.
class NetworkMonitor {
    
    // Shared instance (Singleton) → Use `NetworkMonitor.shared`
    static let shared = NetworkMonitor()
    
    // Apple's network path monitor for detecting connectivity changes
    private let monitor = NWPathMonitor()
    
    // Runs the monitor in the background
    private let queue = DispatchQueue.global(qos: .background)
    
    // Keeps track of the last known status to avoid repeating alerts
    private var lastStatus: NWPath.Status?
    
    // Holds the currently visible alert (if any) so we can close it later
    private var offlineAlert: UIAlertController?
    
    // Private initializer → prevents other parts of the app from creating extra monitors
    private init() {}
    
    // MARK: - Start Real-time Monitoring
    func startMonitoring() {
        monitor.pathUpdateHandler = { [weak self] path in
            DispatchQueue.main.async {
                guard let self = self else { return }
                
                if path.status == .unsatisfied {
                    // No internet → show alert if not already shown
                    if self.offlineAlert == nil {
                        self.showOfflineAlert()
                    }
                } else {
                    // Internet is back → close the alert if it exists
                    if let alert = self.offlineAlert {
                        alert.dismiss(animated: true)
                        self.offlineAlert = nil
                    }
                }
                
                // Save the last status so we know if something changed
                self.lastStatus = path.status
            }
        }
        
        monitor.start(queue: queue)
    }
    
    // MARK: - One-time Check for Internet
    /// Quickly checks if internet is available right now
    func isConnectedNow(completion: @escaping (Bool) -> Void) {
        let quickMonitor = NWPathMonitor()
        
        quickMonitor.pathUpdateHandler = { path in
            completion(path.status == .satisfied)
            quickMonitor.cancel() // Stop after one check
        }
        
        quickMonitor.start(queue: queue)
    }
    
    // MARK: - Show Alert Until Connected
    /// Shows a blocking alert with "Retry" until internet is back
    private func showOfflineAlert() {
        guard let topVC = UIApplication.shared.connectedScenes
            .compactMap({ ($0 as? UIWindowScene)?.keyWindow })
            .first?.rootViewController else { return }
        
        let alert = UIAlertController(
            title: "No Internet",
            message: "📡 You're Offline. Please check your connection.",
            preferredStyle: .alert
        )
        
        // Retry button → checks again and closes alert if connected
        alert.addAction(UIAlertAction(title: "Retry", style: .default, handler: { _ in
            self.isConnectedNow { isConnected in
                if isConnected {
                    DispatchQueue.main.async {
                        alert.dismiss(animated: true)
                        self.offlineAlert = nil
                    }
                } else {
                    // Still offline → re-show the alert
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                        self.showOfflineAlert()
                    }
                }
            }
        }))
        
        // No Cancel button → forces user to reconnect
        topVC.present(alert, animated: true)
        
        // Keep a reference so we can close it later automatically
        offlineAlert = alert
    }
}
