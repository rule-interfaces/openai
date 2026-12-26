public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputJson: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.DecisionInputJson.TypeValue
        public var data: OpenAI.DecisionInputJson.Data

        public init(data: OpenAI.DecisionInputJson.Data) {
            self.data = data
            self.type = .inputJson
        }

        private init(type: OpenAI.DecisionInputJson.TypeValue, data: OpenAI.DecisionInputJson.Data) {
            self.type = type
            self.data = data
        }
    }
}

extension OpenAI.DecisionInputJson.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputJson.Data {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.Dictionary(JSON.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.Dictionary(JSON.coder)).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.Dictionary(JSON.coder).json(value)
                case .list(let value): try JSON.Array(JSON.Dictionary(JSON.coder)).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.DecisionInputJson {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputJson = "input_json"
    }
}

extension OpenAI.DecisionInputJson {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case object([String: JSON])
        indirect case list([[String: JSON]])
        case other(JSON)
    }
}
