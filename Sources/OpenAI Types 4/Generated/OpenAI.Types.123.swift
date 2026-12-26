public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputFunctionCallOutput: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var output: OpenAI.DecisionInputToolOutputContent
        public let type: OpenAI.DecisionInputFunctionCallOutput.TypeValue
        public var id: String?
        public var status: OpenAI.DecisionInputFunctionCallOutput.Status?

        public init(callId: String, output: OpenAI.DecisionInputToolOutputContent, id: String? = nil, status: OpenAI.DecisionInputFunctionCallOutput.Status? = nil) {
            self.callId = callId
            self.output = output
            self.id = id
            self.status = status
            self.type = .functionCallOutput
        }

        private init(
            callId: String,
            output: OpenAI.DecisionInputToolOutputContent,
            type: OpenAI.DecisionInputFunctionCallOutput.TypeValue,
            id: String?,
            status: OpenAI.DecisionInputFunctionCallOutput.Status?
        ) {
            self.callId = callId
            self.output = output
            self.type = type
            self.id = id
            self.status = status
        }
    }
}

extension OpenAI.DecisionInputFunctionCallOutput.Status {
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

extension OpenAI.DecisionInputFunctionCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputFunctionCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenAI.DecisionInputFunctionCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case functionCallOutput = "function_call_output"
    }
}
