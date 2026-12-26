public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaModerationResultBody: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaModerationResultBody.TypeValue
        public var model: String
        public var flagged: Bool
        public var categories: [String: Bool]
        public var categoryScores: [String: Double]
        public var categoryAppliedInputTypes: [String: [OpenAI.BetaModerationResultBody.CategoryAppliedInputTypes]]

        public init(
            model: String,
            flagged: Bool,
            categories: [String: Bool],
            categoryScores: [String: Double],
            categoryAppliedInputTypes: [String: [OpenAI.BetaModerationResultBody.CategoryAppliedInputTypes]]
        ) {
            self.model = model
            self.flagged = flagged
            self.categories = categories
            self.categoryScores = categoryScores
            self.categoryAppliedInputTypes = categoryAppliedInputTypes
            self.type = .moderationResult
        }

        private init(
            type: OpenAI.BetaModerationResultBody.TypeValue,
            model: String,
            flagged: Bool,
            categories: [String: Bool],
            categoryScores: [String: Double],
            categoryAppliedInputTypes: [String: [OpenAI.BetaModerationResultBody.CategoryAppliedInputTypes]]
        ) {
            self.type = type
            self.model = model
            self.flagged = flagged
            self.categories = categories
            self.categoryScores = categoryScores
            self.categoryAppliedInputTypes = categoryAppliedInputTypes
        }
    }
}

extension OpenAI.BetaModerationResultBody.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaModerationResultBody.CategoryAppliedInputTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "image": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .image: "image"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaModerationResultBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case moderationResult = "moderation_result"
    }
}

extension OpenAI.BetaModerationResultBody {
    public enum CategoryAppliedInputTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case image
        case other(String)
    }
}
