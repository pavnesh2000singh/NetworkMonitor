
# 📡 NetworkMonitor (Swift)

`NetworkMonitor` is a lightweight utility for iOS that monitors internet connectivity in real time and shows an alert until the device reconnects.  
It uses Apple's [`NWPathMonitor`](https://developer.apple.com/documentation/network/nwpathmonitor) under the hood, so it's reliable and efficient.

---

## 🚀 Features
- ✅ Real-time internet monitoring
- ✅ One-time connectivity checks
- ✅ Blocks user actions with an alert until reconnected
- ✅ "Retry" button for quick reconnection checks
- ✅ Works with **UIKit** and **SwiftUI**
- ✅ Singleton pattern for easy use

---

## 📦 Installation

### 1. Download the File
[📥 **Download NetworkMonitor.swift**](https://raw.githubusercontent.com/pavnesh2000singh/NetworkMonitor/main/NetworkMonitor.swift)

*(Right-click → Save As to save directly)*

### 2. Add to Your Project
- Drag `NetworkMonitor.swift` into your Xcode project.
- Make sure to check **"Copy items if needed"** when prompted.

---

## 🛠 Usage

### 1. UIKit – Start Monitoring on App Launch
```swift
// In AppDelegate or SceneDelegate
NetworkMonitor.shared.startMonitoring()
```

### 2. SwiftUI – Start Monitoring in `.onAppear`
```swift
import SwiftUI

@main
struct MYAPP: App {
    var body: some Scene {
        WindowGroup {
            SplashScreen()
                .onAppear {
                    NetworkMonitor.shared.startMonitoring()
                }
        }
    }
}
```

### 3. One-Time Connectivity Check
```swift
NetworkMonitor.shared.isConnectedNow { isConnected in
    if isConnected {
        print("✅ Online")
    } else {
        print("📡 Offline")
    }
}
```

---

## 📋 Example Behavior
- If the internet goes down, a blocking alert appears:
  ```
  Title: "No Internet"
  Message: "📡 You're Offline. Please check your connection."
  Button: "Retry"
  ```
- The alert will keep reappearing until internet connectivity is restored.
- Once the internet is back, the alert is dismissed automatically.

---

## 💡 Optional: Use Toast Instead of Alert
If you prefer a non-blocking toast notification, check out my [SwiftToast](https://github.com/pavnesh2000singh/SwiftToast) library.  
With it, you can replace:
```swift
self.showOfflineAlert()
```
with:
```swift
CustomToast.show(message: "📡 You're Offline")
```

---

## 📜 License
This project is open source under the MIT License.  
Feel free to use, modify, and share.

---

## 🔑 Keywords
`NetworkMonitor`  
`iOS Internet Connectivity`  
`NWPathMonitor Swift`  
`SwiftUI Internet Check`  
`UIKit Network Check`  
`iOS Offline Alert`  
`No Internet Alert Swift`  
`Network Reachability Swift`  
`Internet Status SwiftUI`  
`iOS Swift Network Monitoring`

---

**Author:** Pavnesh Kumar Singh  
🔗 [GitHub Profile](https://github.com/pavnesh2000singh)
