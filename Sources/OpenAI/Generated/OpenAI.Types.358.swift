public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LocalEnvironmentParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var skills: [OpenAI.LocalSkillParam]?

        public init(type: String, skills: [OpenAI.LocalSkillParam]? = nil) {
            self.type = type
            self.skills = skills
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerReferenceParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var containerId: String

        public init(type: String, containerId: String) {
            self.type = type
            self.containerId = containerId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomTextFormatParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomGrammarFormatParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var syntax: OpenAI.CustomGrammarFormatParam.Syntax
        public var definition: String

        public init(type: String, syntax: OpenAI.CustomGrammarFormatParam.Syntax, definition: String) {
            self.type = type
            self.syntax = syntax
            self.definition = definition
        }
    }
}

extension OpenAI.CustomGrammarFormatParam {
    public enum Syntax: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case lark
        case regex
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "lark": .lark
                case "regex": .regex
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .lark: "lark"
            case .regex: "regex"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionToolParam: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var description: String?
        public var parameters: JSON?
        public var strict: Bool?
        public var async: Bool?
        public var outputSchema: JSON?
        public var deferLoading: Bool?
        public var allowedCallers: [OpenAI.FunctionToolParam.AllowedCallers]?

        public init(
            name: String,
            type: String,
            description: String? = nil,
            parameters: JSON? = nil,
            strict: Bool? = nil,
            async: Bool? = nil,
            outputSchema: JSON? = nil,
            deferLoading: Bool? = nil,
            allowedCallers: [OpenAI.FunctionToolParam.AllowedCallers]? = nil
        ) {
            self.name = name
            self.type = type
            self.description = description
            self.parameters = parameters
            self.strict = strict
            self.async = async
            self.outputSchema = outputSchema
            self.deferLoading = deferLoading
            self.allowedCallers = allowedCallers
        }
    }
}

extension OpenAI.FunctionToolParam {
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
