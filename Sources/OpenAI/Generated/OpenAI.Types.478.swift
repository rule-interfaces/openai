public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoReadCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var type: String
        public var execution: OpenAI.BetaVideoReadCallOutputItemParam.Execution
        public var status: String
        public var output: OpenAI.BetaVideoReadCallOutputItemParam.Output
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?

        public init(
            callId: String,
            type: String,
            execution: OpenAI.BetaVideoReadCallOutputItemParam.Execution,
            status: String,
            output: OpenAI.BetaVideoReadCallOutputItemParam.Output,
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil
        ) {
            self.callId = callId
            self.type = type
            self.execution = execution
            self.status = status
            self.output = output
            self.agent = agent
            self.id = id
        }
    }
}

extension OpenAI.BetaVideoReadCallOutputItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case client
        case server
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "client": .client
                case "server": .server
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .client: "client"
            case .server: "server"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.BetaVideoReadCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case betaVideoMediaParam(OpenAI.BetaVideoMediaParam)
        indirect case text(String)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject { return .betaVideoMediaParam(try OpenAI.BetaVideoMediaParam.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaVideoMediaParam(let value): try OpenAI.BetaVideoMediaParam.coder.json(value)
                    case .text(let value): try String.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
