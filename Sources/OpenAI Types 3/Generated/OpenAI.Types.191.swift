public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCodeInterpreterToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaCodeInterpreterToolCall.TypeValue
        public var id: String
        public var status: OpenAI.BetaCodeInterpreterToolCall.Status
        public var containerId: String
        public var agent: OpenAI.BetaAgentTag?
        public var code: String?
        public var outputs: [OpenAI.BetaCodeInterpreterToolCall.Outputs]?

        public init(
            id: String,
            status: OpenAI.BetaCodeInterpreterToolCall.Status,
            containerId: String,
            agent: OpenAI.BetaAgentTag? = nil,
            code: String? = nil,
            outputs: [OpenAI.BetaCodeInterpreterToolCall.Outputs]? = nil
        ) {
            self.id = id
            self.status = status
            self.containerId = containerId
            self.agent = agent
            self.code = code
            self.outputs = outputs
            self.type = .codeInterpreterCall
        }

        private init(
            type: OpenAI.BetaCodeInterpreterToolCall.TypeValue,
            id: String,
            status: OpenAI.BetaCodeInterpreterToolCall.Status,
            containerId: String,
            agent: OpenAI.BetaAgentTag?,
            code: String?,
            outputs: [OpenAI.BetaCodeInterpreterToolCall.Outputs]?
        ) {
            self.type = type
            self.id = id
            self.status = status
            self.containerId = containerId
            self.agent = agent
            self.code = code
            self.outputs = outputs
        }
    }
}

extension OpenAI.BetaCodeInterpreterToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaCodeInterpreterToolCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "incomplete": .incomplete
            case "interpreting": .interpreting
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .interpreting: "interpreting"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaCodeInterpreterToolCall.Outputs {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("logs") { return .betaCodeInterpreterOutputLogs(try OpenAI.BetaCodeInterpreterOutputLogs.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .betaCodeInterpreterOutputImage(try OpenAI.BetaCodeInterpreterOutputImage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaCodeInterpreterOutputLogs(let value): try OpenAI.BetaCodeInterpreterOutputLogs.coder.json(value)
                case .betaCodeInterpreterOutputImage(let value): try OpenAI.BetaCodeInterpreterOutputImage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaCodeInterpreterToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeInterpreterCall = "code_interpreter_call"
    }
}

extension OpenAI.BetaCodeInterpreterToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case interpreting
        case failed
        case other(String)
    }
}

extension OpenAI.BetaCodeInterpreterToolCall {
    public enum Outputs: Hashable, Sendable, JSON.Coded {
        indirect case betaCodeInterpreterOutputLogs(OpenAI.BetaCodeInterpreterOutputLogs)
        indirect case betaCodeInterpreterOutputImage(OpenAI.BetaCodeInterpreterOutputImage)
        case other(JSON)
    }
}
