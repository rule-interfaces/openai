public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCustomToolCallOutputResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaCustomToolCallOutputResource.TypeValue
        public var id: String
        public var callId: String
        public var output: OpenAI.BetaCustomToolCallOutputResource.Output
        public var status: OpenAI.BetaCustomToolCallOutputResource.Status
        public var agent: OpenAI.BetaAgentTag?
        public var caller: OpenAI.BetaToolCallCallerParam?
        public var createdBy: String?

        public init(
            id: String,
            callId: String,
            output: OpenAI.BetaCustomToolCallOutputResource.Output,
            status: OpenAI.BetaCustomToolCallOutputResource.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            caller: OpenAI.BetaToolCallCallerParam? = nil,
            createdBy: String? = nil
        ) {
            self.id = id
            self.callId = callId
            self.output = output
            self.status = status
            self.agent = agent
            self.caller = caller
            self.createdBy = createdBy
            self.type = .customToolCallOutput
        }

        private init(
            type: OpenAI.BetaCustomToolCallOutputResource.TypeValue,
            id: String,
            callId: String,
            output: OpenAI.BetaCustomToolCallOutputResource.Output,
            status: OpenAI.BetaCustomToolCallOutputResource.Status,
            agent: OpenAI.BetaAgentTag?,
            caller: OpenAI.BetaToolCallCallerParam?,
            createdBy: String?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.output = output
            self.status = status
            self.agent = agent
            self.caller = caller
            self.createdBy = createdBy
        }
    }
}

extension OpenAI.BetaCustomToolCallOutputResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaCustomToolCallOutputResource.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(OpenAI.BetaFunctionAndCustomToolCallOutput.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(OpenAI.BetaFunctionAndCustomToolCallOutput.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaCustomToolCallOutputResource.Status {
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

extension OpenAI.BetaCustomToolCallOutputResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCallOutput = "custom_tool_call_output"
    }
}

extension OpenAI.BetaCustomToolCallOutputResource {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.BetaFunctionAndCustomToolCallOutput])
        case other(JSON)
    }
}

extension OpenAI.BetaCustomToolCallOutputResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}
