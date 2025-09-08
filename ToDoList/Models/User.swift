//
//  User.swift
//  ToDoList
//
//  Created by MTMadmin on 04/09/2025.
//

import Foundation

struct User : Codable {
    let id : String
    let name : String
    let email : String
    let joined : TimeInterval
}
