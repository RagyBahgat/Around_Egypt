//
//  ConnectivityChecker.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

import Foundation
import Network

final class ConnectivityChecker: ConnectivityCheckerProtocol {
  private let monitor = NWPathMonitor()
  private let queue = DispatchQueue(label: "NWMonitor")
  private(set) var isConnected: Bool = false

  func startMonitoring() {
    monitor.pathUpdateHandler = { [weak self] path in
      self?.isConnected = path.status == .satisfied
    }
    monitor.start(queue: queue)
  }
  func stopMonitoring() { monitor.cancel() }

  func waitForConnection(timeout: TimeInterval) async -> Bool {
    if isConnected { return true }
    return await withCheckedContinuation { cont in
      let deadline = DispatchTime.now() + timeout
      var observer: Any?
      monitor.pathUpdateHandler = { path in
        if path.status == .satisfied { cont.resume(returning: true) ; observer = nil }
      }
      DispatchQueue.global().asyncAfter(deadline: deadline) { cont.resume(returning: self.isConnected) }
    }
  }
}
