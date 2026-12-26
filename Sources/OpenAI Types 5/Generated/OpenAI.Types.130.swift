public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoReadCallOutput: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.VideoReadCallOutput.TypeValue
        public var id: String
        public var callId: String
        public var execution: OpenAI.VideoReadCallOutput.Execution
        public var status: OpenAI.VideoReadCallOutput.Status
        public var output: OpenAI.VideoReadCallOutput.Output?

        public init(id: String, callId: String, execution: OpenAI.VideoReadCallOutput.Execution, status: OpenAI.VideoReadCallOutput.Status, output: OpenAI.VideoReadCallOutput.Output? = nil) {
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
            self.output = output
            self.type = .videoReadCallOutput
        }

        private init(
            type: OpenAI.VideoReadCallOutput.TypeValue,
            id: String,
            callId: String,
            execution: OpenAI.VideoReadCallOutput.Execution,
            status: OpenAI.VideoReadCallOutput.Status,
            output: OpenAI.VideoReadCallOutput.Output?
        ) {
            self.type = type
            self.id = id
            self.callId = callId
            self.execution = execution
            self.status = status
            self.output = output
        }
    }
}

extension OpenAI.VideoReadCallOutput.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VideoReadCallOutput.Execution {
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

extension OpenAI.VideoReadCallOutput.Status {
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

extension OpenAI.VideoReadCallOutput.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .videoMedia(try OpenAI.VideoMedia.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .videoMedia(let value): try OpenAI.VideoMedia.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.VideoReadCallOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoReadCallOutput = "video_read_call_output"
    }
}

extension OpenAI.VideoReadCallOutput {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}

extension OpenAI.VideoReadCallOutput {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case incomplete
        case other(String)
    }
}

extension OpenAI.VideoReadCallOutput {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case videoMedia(OpenAI.VideoMedia)
        indirect case text(String)
        case other(JSON)
    }
}
