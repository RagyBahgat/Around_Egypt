//
//  NetworkConfiguration.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 17/11/2025.
//

import Foundation

struct NetworkConfiguration {
    let baseURL: String
    let timeout: TimeInterval
    
    static let `default` = NetworkConfiguration(
        baseURL: "https://aroundegypt.34ml.com",
        timeout: 30.0
    )
}
