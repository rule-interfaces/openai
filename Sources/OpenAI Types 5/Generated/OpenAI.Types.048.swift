public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CodeInterpreterTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CodeInterpreterTool.TypeValue
        public var container: OpenAI.CodeInterpreterTool.Container
        public var allowedCallers: [OpenAI.CodeInterpreterTool.AllowedCallers]?

        public init(container: OpenAI.CodeInterpreterTool.Container, allowedCallers: [OpenAI.CodeInterpreterTool.AllowedCallers]? = nil) {
            self.container = container
            self.allowedCallers = allowedCallers
            self.type = .codeInterpreter
        }

        private init(type: OpenAI.CodeInterpreterTool.TypeValue, container: OpenAI.CodeInterpreterTool.Container, allowedCallers: [OpenAI.CodeInterpreterTool.AllowedCallers]?) {
            self.type = type
            self.container = container
            self.allowedCallers = allowedCallers
        }
    }
}

extension OpenAI.CodeInterpreterTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CodeInterpreterTool.Container {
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

extension OpenAI.CodeInterpreterTool.AllowedCallers {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "programmatic": .programmatic
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .programmatic: "programmatic"
        case .other(let value): value
        }
    }
}

extension OpenAI.CodeInterpreterTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeInterpreter = "code_interpreter"
    }
}

extension OpenAI.CodeInterpreterTool {
    public enum Container: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case autoCodeInterpreterToolParam(OpenAI.AutoCodeInterpreterToolParam)
        case other(JSON)
    }
}

extension OpenAI.CodeInterpreterTool {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case programmatic
        case other(String)
    }
}
