public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionCallOutputItemResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var turnId: String
        public let type: OpenAI.FunctionCallOutputItemResource.TypeValue
        public var callId: String
        public var status: OpenAI.FunctionCallOutputItemResource.Status
        public var output: OpenAI.FunctionCallOutputResource?
        public var error: String?

        public init(id: String, turnId: String, callId: String, status: OpenAI.FunctionCallOutputItemResource.Status, output: OpenAI.FunctionCallOutputResource? = nil, error: String? = nil) {
            self.id = id
            self.turnId = turnId
            self.callId = callId
            self.status = status
            self.output = output
            self.error = error
            self.type = .functionCallOutput
        }

        private init(
            id: String,
            turnId: String,
            type: OpenAI.FunctionCallOutputItemResource.TypeValue,
            callId: String,
            status: OpenAI.FunctionCallOutputItemResource.Status,
            output: OpenAI.FunctionCallOutputResource?,
            error: String?
        ) {
            self.id = id
            self.turnId = turnId
            self.type = type
            self.callId = callId
            self.status = status
            self.output = output
            self.error = error
        }
    }
}

extension OpenAI.FunctionCallOutputItemResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.FunctionCallOutputItemResource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "failed": .failed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .failed: "failed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.FunctionCallOutputItemResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCallOutput = "function_call_output"
    }
}

extension OpenAI.FunctionCallOutputItemResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case failed
        case incomplete
        case other(String)
    }
}
