public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreterToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CodeInterpreterToolCall.TypeValue
        public var id: String
        public var status: OpenAI.CodeInterpreterToolCall.Status
        public var containerId: String
        public var code: String?
        public var outputs: [OpenAI.CodeInterpreterToolCall.Outputs]?

        public init(id: String, status: OpenAI.CodeInterpreterToolCall.Status, containerId: String, code: String? = nil, outputs: [OpenAI.CodeInterpreterToolCall.Outputs]? = nil) {
            self.id = id
            self.status = status
            self.containerId = containerId
            self.code = code
            self.outputs = outputs
            self.type = .codeInterpreterCall
        }

        private init(
            type: OpenAI.CodeInterpreterToolCall.TypeValue,
            id: String,
            status: OpenAI.CodeInterpreterToolCall.Status,
            containerId: String,
            code: String?,
            outputs: [OpenAI.CodeInterpreterToolCall.Outputs]?
        ) {
            self.type = type
            self.id = id
            self.status = status
            self.containerId = containerId
            self.code = code
            self.outputs = outputs
        }
    }
}

extension OpenAI.CodeInterpreterToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CodeInterpreterToolCall.Status {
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

extension OpenAI.CodeInterpreterToolCall.Outputs {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("logs") { return .codeInterpreterOutputLogs(try OpenAI.CodeInterpreterOutputLogs.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .codeInterpreterOutputImage(try OpenAI.CodeInterpreterOutputImage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .codeInterpreterOutputLogs(let value): try OpenAI.CodeInterpreterOutputLogs.coder.json(value)
                case .codeInterpreterOutputImage(let value): try OpenAI.CodeInterpreterOutputImage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.CodeInterpreterToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeInterpreterCall = "code_interpreter_call"
    }
}

extension OpenAI.CodeInterpreterToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case interpreting
        case failed
        case other(String)
    }
}

extension OpenAI.CodeInterpreterToolCall {
    public enum Outputs: Hashable, Sendable, JSON.Coded {
        indirect case codeInterpreterOutputLogs(OpenAI.CodeInterpreterOutputLogs)
        indirect case codeInterpreterOutputImage(OpenAI.CodeInterpreterOutputImage)
        case other(JSON)
    }
}
