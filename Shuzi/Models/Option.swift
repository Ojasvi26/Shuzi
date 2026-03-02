//
//  Option.swift
//  Shuzi
//
//  Created by Ojasvi Hardas on 26/02/26.
//

import Foundation

struct Option: Identifiable, Equatable{
    let id = UUID()
    let number: Int
    let chinese: String
    let pinyin: String
    
    static var one: Option = .init(
        number: 1,
        chinese: "--",
        pinyin: "yi"
    )
}
