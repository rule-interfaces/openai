public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionChoiceParam: Hashable, Sendable, JSON.Coded {
        public var value: OpenAI.LiveDecisionChoiceParam.Value
        public var description: String?

        public init(value: OpenAI.LiveDecisionChoiceParam.Value, description: String? = nil) {
            self.value = value
            self.description = description
        }
    }
}

extension OpenAI.LiveDecisionChoiceParam.Value {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveDecisionChoiceParam {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        case other(JSON)
    }
}
