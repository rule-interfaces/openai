public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseVideoReadTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseVideoReadTool.TypeValue
        public var execution: OpenAI.BetaResponseVideoReadTool.Execution

        public init(execution: OpenAI.BetaResponseVideoReadTool.Execution) {
            self.execution = execution
            self.type = .videoRead
        }

        private init(type: OpenAI.BetaResponseVideoReadTool.TypeValue, execution: OpenAI.BetaResponseVideoReadTool.Execution) {
            self.type = type
            self.execution = execution
        }
    }
}

extension OpenAI.BetaResponseVideoReadTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseVideoReadTool.Execution {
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

extension OpenAI.BetaResponseVideoReadTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoRead = "video_read"
    }
}

extension OpenAI.BetaResponseVideoReadTool {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}
