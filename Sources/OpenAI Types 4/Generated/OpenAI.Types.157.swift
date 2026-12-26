public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoReadCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaVideoReadCallOutput.TypeValue
        public var id: String
        public var callId: String
        public var execution: OpenAI.BetaVideoReadCallOutput.Execution
        public var status: OpenAI.BetaVideoReadCallOutput.Status
        public var agent: OpenAI.BetaAgentTag?
        public var output: OpenAI.BetaVideoReadCallOutput.Output?

        public init(
            id: String,
            callId: String,
            execution: OpenAI.BetaVideoReadCallOutput.Execution,
            status: OpenAI.BetaVideoReadCallOutput.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            output: OpenAI.BetaVideoReadCallOutput.Output? = nil
        ) {
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
            self.agent = agent
            self.output = output
            self.type = .videoReadCallOutput
        }

        private init(
            type: OpenAI.BetaVideoReadCallOutput.TypeValue,
            id: String,
            callId: String,
            execution: OpenAI.BetaVideoReadCallOutput.Execution,
            status: OpenAI.BetaVideoReadCallOutput.Status,
            agent: OpenAI.BetaAgentTag?,
            output: OpenAI.BetaVideoReadCallOutput.Output?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
            self.agent = agent
            self.output = output
        }
    }
}

extension OpenAI.BetaVideoReadCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaVideoReadCallOutput.Execution {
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

extension OpenAI.BetaVideoReadCallOutput.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaVideoReadCallOutput.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .betaVideoMedia(try OpenAI.BetaVideoMedia.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaVideoMedia(let value): try OpenAI.BetaVideoMedia.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaVideoReadCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoReadCallOutput = "video_read_call_output"
    }
}

extension OpenAI.BetaVideoReadCallOutput {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}

extension OpenAI.BetaVideoReadCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenAI.BetaVideoReadCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case betaVideoMedia(OpenAI.BetaVideoMedia)
        indirect case text(String)
        case other(JSON)
    }
}
