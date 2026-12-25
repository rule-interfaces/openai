public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreterTool: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var container: OpenAI.CodeInterpreterTool.Container
        public var allowedCallers: [OpenAI.CodeInterpreterTool.AllowedCallers]?

        public init(type: String, container: OpenAI.CodeInterpreterTool.Container, allowedCallers: [OpenAI.CodeInterpreterTool.AllowedCallers]? = nil) {
            self.type = type
            self.container = container
            self.allowedCallers = allowedCallers
        }
    }
}

extension OpenAI.CodeInterpreterTool {
    public enum Container: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case autoCodeInterpreterToolParam(OpenAI.AutoCodeInterpreterToolParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("auto") { return .autoCodeInterpreterToolParam(try OpenAI.AutoCodeInterpreterToolParam.coder.parse(json: json)) }
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .autoCodeInterpreterToolParam(let value): try OpenAI.AutoCodeInterpreterToolParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.CodeInterpreterTool {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case direct
        case programmatic
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "direct": .direct
                case "programmatic": .programmatic
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .direct: "direct"
            case .programmatic: "programmatic"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClockToolParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgrammaticToolCallingParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
