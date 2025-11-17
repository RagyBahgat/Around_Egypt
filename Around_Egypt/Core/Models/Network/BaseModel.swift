//
//  BaseModel.swift
//  Around_Egypt
//
//  Created by Ragy Bahgat on 18/11/2025.
//

struct BaseModel<T: Decodable>: Decodable {
    var meta: Meta?
    var data: T?
}
