public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDelegationTextInputParam: Hashable, Sendable, JSON.Coded {
        public var verbosity: OpenAI.LiveDelegationTextInputParam.Verbosity?

        public init(verbosity: OpenAI.LiveDelegationTextInputParam.Verbosity? = nil) {
            self.verbosity = verbosity
        }
    }
}

extension OpenAI.LiveDelegationTextInputParam {
    public enum Verbosity: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case medium
        case high
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "low": .low
                case "medium": .medium
                case "high": .high
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveFunctionToolInputParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String?
        public var parameters: JSON?
        public var strict: Bool?

        public init(type: String, name: String, description: String? = nil, parameters: JSON? = nil, strict: Bool? = nil) {
            self.type = type
            self.name = name
            self.description = description
            self.parameters = parameters
            self.strict = strict
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveWebSearchToolInputParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveFileSearchToolInputParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveCodeInterpreterToolInputParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
