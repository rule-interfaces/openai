public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionInputJsonParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveDecisionInputJsonParam.TypeValue
        public var data: OpenAI.LiveDecisionInputJsonParam.Data

        public init(data: OpenAI.LiveDecisionInputJsonParam.Data) {
            self.data = data
            self.type = .inputJson
        }

        private init(type: OpenAI.LiveDecisionInputJsonParam.TypeValue, data: OpenAI.LiveDecisionInputJsonParam.Data) {
            self.type = type
            self.data = data
        }
    }
}

extension OpenAI.LiveDecisionInputJsonParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveDecisionInputJsonParam.Data {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .liveDecisionJsonObject(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .liveDecisionJsonObject(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveDecisionInputJsonParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inputJson = "input_json"
    }
}

extension OpenAI.LiveDecisionInputJsonParam {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case liveDecisionJsonObject(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}
