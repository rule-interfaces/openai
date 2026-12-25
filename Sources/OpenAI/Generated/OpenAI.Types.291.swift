public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtherChunkingStrategyResponseParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StaticChunkingStrategy: Hashable, Sendable, JSON.Coded {
        public var maxChunkSizeTokens: Int64
        public var chunkOverlapTokens: Int64

        public init(maxChunkSizeTokens: Int64, chunkOverlapTokens: Int64) {
            self.maxChunkSizeTokens = maxChunkSizeTokens
            self.chunkOverlapTokens = chunkOverlapTokens
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreSearchResultItem: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var filename: String
        public var score: Double
        public var content: [OpenAI.VectorStoreSearchResultContentObject]
        public var attributes: [String: OpenAI.VectorStoreSearchResultItem.Attributes]?

        public init(fileId: String, filename: String, score: Double, content: [OpenAI.VectorStoreSearchResultContentObject], attributes: [String: OpenAI.VectorStoreSearchResultItem.Attributes]? = nil)
        {
            self.fileId = fileId
            self.filename = filename
            self.score = score
            self.content = content
            self.attributes = attributes
        }
    }
}

extension OpenAI.VectorStoreSearchResultItem {
    public enum Attributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                    if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .number(let value): try Double.coder.json(value)
                    case .flag(let value): try Bool.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SafetyCaseNotice: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.SafetyCaseNotice.TypeValue

        public init(type: OpenAI.SafetyCaseNotice.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.SafetyCaseNotice {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case warning
        case deactivation
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "warning": .warning
                case "deactivation": .deactivation
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .warning: "warning"
            case .deactivation: "deactivation"
            case .other(let value): value
            }
        }
    }
}
