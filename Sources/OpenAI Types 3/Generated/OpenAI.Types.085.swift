public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaProgramOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.BetaProgramOutputItemParam.TypeValue
        public var callId: String
        public var result: String
        public var status: OpenAI.BetaProgramOutputItemParam.Status
        public var agent: OpenAI.BetaAgentTagParam?

        public init(id: String, callId: String, result: String, status: OpenAI.BetaProgramOutputItemParam.Status, agent: OpenAI.BetaAgentTagParam? = nil) {
            self.id = id
            self.callId = callId
            self.result = result
            self.status = status
            self.agent = agent
            self.type = .programOutput
        }

        private init(
            id: String,
            type: OpenAI.BetaProgramOutputItemParam.TypeValue,
            callId: String,
            result: String,
            status: OpenAI.BetaProgramOutputItemParam.Status,
            agent: OpenAI.BetaAgentTagParam?
        ) {
            self.id = id
            self.type = type
            self.callId = callId
            self.result = result
            self.status = status
            self.agent = agent
        }
    }
}

extension OpenAI.BetaProgramOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaProgramOutputItemParam.Status {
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

extension OpenAI.BetaProgramOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case programOutput = "program_output"
    }
}

extension OpenAI.BetaProgramOutputItemParam {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case completed
        case incomplete
        case other(String)
    }
}
