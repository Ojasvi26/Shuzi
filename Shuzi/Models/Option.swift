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
        chinese: "一",
        pinyin: "yi"
    )
    
    static var two: Option = .init(
        number: 2,
        chinese: "一",
        pinyin: "yi"
    )
    static var three: Option = .init(
        number: 3,
        chinese: "一",
        pinyin: "yi"
    )
    static var four: Option = .init(
        number: 4,
        chinese: "一",
        pinyin: "yi"
    )
    
}
