public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgramOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ProgramOutput.TypeValue
        public var id: String
        public var callId: String
        public var result: String
        public var status: OpenAI.ProgramOutput.Status

        public init(id: String, callId: String, result: String, status: OpenAI.ProgramOutput.Status) {
            self.id = id
            self.callId = callId
            self.result = result
            self.status = status
            self.type = .programOutput
        }

        private init(type: OpenAI.ProgramOutput.TypeValue, id: String, callId: String, result: String, status: OpenAI.ProgramOutput.Status) {
            self.type = type
            self.id = id
            self.callId = callId
            self.result = result
            self.status = status
        }
    }
}

extension OpenAI.ProgramOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ProgramOutput.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "completed": .completed
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .completed: "completed"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension OpenAI.ProgramOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case programOutput = "program_output"
    }
}

extension OpenAI.ProgramOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case incomplete
        case other(String)
    }
}
