public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStoreSearchResultItem: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var filename: String
        public var score: Double
        public var content: [OpenAI.VectorStoreSearchResultContentObject]
        public var attributes: [String: OpenAI.VectorStoreSearchResultItem.Attributes]?

        public init(
            fileId: String,
            filename: String,
            score: Double,
            content: [OpenAI.VectorStoreSearchResultContentObject],
            attributes: [String: OpenAI.VectorStoreSearchResultItem.Attributes]? = nil
        ) {
            self.fileId = fileId
            self.filename = filename
            self.score = score
            self.content = content
            self.attributes = attributes
        }
    }
}

extension OpenAI.VectorStoreSearchResultItem.Attributes {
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

extension OpenAI.VectorStoreSearchResultItem {
    public enum Attributes: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
