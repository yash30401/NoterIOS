//
//  Note.swift
//  Noter
//
//  Created by Yash on 29/08/25.
//


import Foundation

struct Note: Identifiable, Codable{
    var id: UUID
    var title: String
    var content: String
    var date: Date
}
