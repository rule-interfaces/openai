public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCodeInterpreterTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaCodeInterpreterTool.TypeValue
        public var container: OpenAI.BetaCodeInterpreterTool.Container
        public var allowedCallers: [OpenAI.BetaCodeInterpreterTool.AllowedCallers]?

        public init(container: OpenAI.BetaCodeInterpreterTool.Container, allowedCallers: [OpenAI.BetaCodeInterpreterTool.AllowedCallers]? = nil) {
            self.container = container
            self.allowedCallers = allowedCallers
            self.type = .codeInterpreter
        }

        private init(type: OpenAI.BetaCodeInterpreterTool.TypeValue, container: OpenAI.BetaCodeInterpreterTool.Container, allowedCallers: [OpenAI.BetaCodeInterpreterTool.AllowedCallers]?) {
            self.type = type
            self.container = container
            self.allowedCallers = allowedCallers
        }
    }
}

extension OpenAI.BetaCodeInterpreterTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaCodeInterpreterTool.Container {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("auto") { return .betaAutoCodeInterpreterToolParam(try OpenAI.BetaAutoCodeInterpreterToolParam.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .betaAutoCodeInterpreterToolParam(let value): try OpenAI.BetaAutoCodeInterpreterToolParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaCodeInterpreterTool.AllowedCallers {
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

extension OpenAI.BetaCodeInterpreterTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case codeInterpreter = "code_interpreter"
    }
}

extension OpenAI.BetaCodeInterpreterTool {
    public enum Container: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case betaAutoCodeInterpreterToolParam(OpenAI.BetaAutoCodeInterpreterToolParam)
        case other(JSON)
    }
}

extension OpenAI.BetaCodeInterpreterTool {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case programmatic
        case other(String)
    }
}
