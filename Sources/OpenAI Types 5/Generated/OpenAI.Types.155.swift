public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoReadCallOutputItemParam: Hashable, Sendable, JSON.Coded {
        public var callId: String
        public let type: OpenAI.VideoReadCallOutputItemParam.TypeValue
        public var execution: OpenAI.VideoReadCallOutputItemParam.Execution
        public let status: OpenAI.VideoReadCallOutputItemParam.Status
        public var output: OpenAI.VideoReadCallOutputItemParam.Output
        public var id: String?

        public init(callId: String, execution: OpenAI.VideoReadCallOutputItemParam.Execution, output: OpenAI.VideoReadCallOutputItemParam.Output, id: String? = nil) {
            self.callId = callId
            self.execution = execution
            self.output = output
            self.id = id
            self.type = .videoReadCallOutput
            self.status = .completed
        }

        private init(
            callId: String,
            type: OpenAI.VideoReadCallOutputItemParam.TypeValue,
            execution: OpenAI.VideoReadCallOutputItemParam.Execution,
            status: OpenAI.VideoReadCallOutputItemParam.Status,
            output: OpenAI.VideoReadCallOutputItemParam.Output,
            id: String?
        ) {
            self.callId = callId
            self.type = type
            self.execution = execution
            self.status = status
            self.output = output
            self.id = id
        }
    }
}

extension OpenAI.VideoReadCallOutputItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.VideoReadCallOutputItemParam.Execution {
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

extension OpenAI.VideoReadCallOutputItemParam.Status {
    public var description: String { rawValue }
}

extension OpenAI.VideoReadCallOutputItemParam.Output {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .videoMediaParam(try OpenAI.VideoMediaParam.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .videoMediaParam(let value): try OpenAI.VideoMediaParam.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.VideoReadCallOutputItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case videoReadCallOutput = "video_read_call_output"
    }
}

extension OpenAI.VideoReadCallOutputItemParam {
    public enum Execution: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case client
        case server
        case other(String)
    }
}

extension OpenAI.VideoReadCallOutputItemParam {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case completed
    }
}

extension OpenAI.VideoReadCallOutputItemParam {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case videoMediaParam(OpenAI.VideoMediaParam)
        indirect case text(String)
        case other(JSON)
    }
}
