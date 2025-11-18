//
//  Untitled.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

import Foundation

protocol ConnectivityChecking {
  var isConnected: Bool { get }
  func startMonitoring()
  func stopMonitoring()
  func waitForConnection(timeout: TimeInterval) async -> Bool
}
