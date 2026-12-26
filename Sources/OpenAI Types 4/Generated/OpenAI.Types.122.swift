public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecisionInputCustomToolCallOutput: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public var output: OpenAI.DecisionInputToolOutputContent
        public let type: OpenAI.DecisionInputCustomToolCallOutput.TypeValue
        public var id: String?
        public var status: OpenAI.DecisionInputCustomToolCallOutput.Status?

        public init(callId: String, output: OpenAI.DecisionInputToolOutputContent, id: String? = nil, status: OpenAI.DecisionInputCustomToolCallOutput.Status? = nil) {
            self.callId = callId
            self.output = output
            self.id = id
            self.status = status
            self.type = .customToolCallOutput
        }

        private init(
            callId: String,
            output: OpenAI.DecisionInputToolOutputContent,
            type: OpenAI.DecisionInputCustomToolCallOutput.TypeValue,
            id: String?,
            status: OpenAI.DecisionInputCustomToolCallOutput.Status?
        ) {
            self.callId = callId
            self.output = output
            self.type = type
            self.id = id
            self.status = status
        }
    }
}

extension OpenAI.DecisionInputCustomToolCallOutput.Status {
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

extension OpenAI.DecisionInputCustomToolCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.DecisionInputCustomToolCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenAI.DecisionInputCustomToolCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customToolCallOutput = "custom_tool_call_output"
    }
}
