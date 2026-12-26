public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseVideoReadTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseVideoReadTool.TypeValue
        public var execution: OpenAI.ResponseVideoReadTool.Execution

        public init(execution: OpenAI.ResponseVideoReadTool.Execution) {
            self.execution = execution
            self.type = .videoRead
        }

        private init(type: OpenAI.ResponseVideoReadTool.TypeValue, execution: OpenAI.ResponseVideoReadTool.Execution) {
            self.type = type
            self.execution = execution
        }
    }
}

extension OpenAI.ResponseVideoReadTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseVideoReadTool.Execution {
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

extension OpenAI.ResponseVideoReadTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoRead = "video_read"
    }
}

extension OpenAI.ResponseVideoReadTool {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}
