public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoReadCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: OpenAI.BetaVideoReadCallOutputItemParam.TypeValue
        public var execution: OpenAI.BetaVideoReadCallOutputItemParam.Execution
        public let status: OpenAI.BetaVideoReadCallOutputItemParam.Status
        public var output: OpenAI.BetaVideoReadCallOutputItemParam.Output
        public var agent: OpenAI.BetaAgentTagParam?
        public var id: String?

        public init(
            callId: String,
            execution: OpenAI.BetaVideoReadCallOutputItemParam.Execution,
            output: OpenAI.BetaVideoReadCallOutputItemParam.Output,
            agent: OpenAI.BetaAgentTagParam? = nil,
            id: String? = nil
        ) {
            self.callId = callId
            self.execution = execution
            self.output = output
            self.agent = agent
            self.id = id
            self.type = .videoReadCallOutput
            self.status = .completed
        }

        private init(
            callId: String,
            type: OpenAI.BetaVideoReadCallOutputItemParam.TypeValue,
            execution: OpenAI.BetaVideoReadCallOutputItemParam.Execution,
            status: OpenAI.BetaVideoReadCallOutputItemParam.Status,
            output: OpenAI.BetaVideoReadCallOutputItemParam.Output,
            agent: OpenAI.BetaAgentTagParam?,
            id: String?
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

extension OpenAI.BetaVideoReadCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaVideoReadCallOutputItemParam.Execution {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client": .client
            case "server": .server
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .client: "client"
        case .server: "server"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaVideoReadCallOutputItemParam.Status {
    public var description: String { rawValue }
}

extension OpenAI.BetaVideoReadCallOutputItemParam.Output {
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

extension OpenAI.BetaVideoReadCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoReadCallOutput = "video_read_call_output"
    }
}

extension OpenAI.BetaVideoReadCallOutputItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}

extension OpenAI.BetaVideoReadCallOutputItemParam {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case completed
    }
}

extension OpenAI.BetaVideoReadCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case betaVideoMediaParam(OpenAI.BetaVideoMediaParam)
        indirect case text(String)
        case other(JSON)
    }
}
