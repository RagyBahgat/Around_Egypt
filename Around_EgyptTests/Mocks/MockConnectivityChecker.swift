//
//  MockConnectivityChecker.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 19/11/2025.
//

import Foundation
@testable import Around_Egypt

class MockConnectivityChecker: ConnectivityCheckerProtocol {
    var isConnected: Bool = true
    var startMonitoringCalled = false
    var stopMonitoringCalled = false
    
    func waitForConnection(timeout: TimeInterval) async -> Bool {
        return isConnected
    }
    
    func startMonitoring() {
        startMonitoringCalled = true
    }
    
    func stopMonitoring() {
        stopMonitoringCalled = true
    }
}
