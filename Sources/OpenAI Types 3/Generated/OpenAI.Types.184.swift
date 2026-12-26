public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaProgramOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaProgramOutput.TypeValue
        public var id: String
        public var callId: String
        public var result: String
        public var status: OpenAI.BetaProgramOutput.Status
        public var agent: OpenAI.BetaAgentTag?

        public init(id: String, callId: String, result: String, status: OpenAI.BetaProgramOutput.Status, agent: OpenAI.BetaAgentTag? = nil) {
            self.id = id
            self.callId = callId
            self.result = result
            self.status = status
            self.agent = agent
            self.type = .programOutput
        }

        private init(type: OpenAI.BetaProgramOutput.TypeValue, id: String, callId: String, result: String, status: OpenAI.BetaProgramOutput.Status, agent: OpenAI.BetaAgentTag?) {
            self.type = type
            self.id = id
            self.callId = callId
            self.result = result
            self.status = status
            self.agent = agent
        }
    }
}

extension OpenAI.BetaProgramOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaProgramOutput.Status {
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

extension OpenAI.BetaProgramOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case programOutput = "program_output"
    }
}

extension OpenAI.BetaProgramOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case incomplete
        case other(String)
    }
}
