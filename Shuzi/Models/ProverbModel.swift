

import Foundation

// MARK: - ProverbModel
struct ProverbModel: Codable {
    let id, proverb, pinyin, translation: String

    enum CodingKeys: String, CodingKey {
        case id = "_id"
        case proverb, pinyin, translation
    }
    
    static func defaultQuote() -> ProverbModel {
        .init(
            id: "63e6ae053bd28e8c186fdf5b",
            proverb: "先到先得。 ",
            pinyin: "Xiān dào xiān dé",
            translation: "The first to arrive is the first to succeed."
        )
    }
}
