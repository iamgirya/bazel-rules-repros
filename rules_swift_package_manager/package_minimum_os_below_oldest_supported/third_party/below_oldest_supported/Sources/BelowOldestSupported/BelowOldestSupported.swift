import Network

// NWPathMonitor is available since iOS 12.0, the oldest version Xcode builds for.
public func checkConnectivity() {
    let monitor = NWPathMonitor()
    _ = monitor.currentPath
}
