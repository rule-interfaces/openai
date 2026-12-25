public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheUnavailableDiagnosticsBody: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationResultBody: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var model: String
        public var flagged: Bool
        public var categories: [String: Bool]
        public var categoryScores: [String: Double]
        public var categoryAppliedInputTypes: [String: [OpenAI.ModerationResultBody.CategoryAppliedInputTypes]]

        public init(
            type: String,
            model: String,
            flagged: Bool,
            categories: [String: Bool],
            categoryScores: [String: Double],
            categoryAppliedInputTypes: [String: [OpenAI.ModerationResultBody.CategoryAppliedInputTypes]]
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

extension OpenAI.ModerationResultBody {
    public enum CategoryAppliedInputTypes: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case text
        case image
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "text": .text
                case "image": .image
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .text: "text"
            case .image: "image"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModerationErrorBody: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var code: String
        public var message: String

        public init(type: String, code: String, message: String) {
            self.type = type
            self.code = code
            self.message = message
        }
    }
}
