public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolChoiceAllowed: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaToolChoiceAllowed.TypeValue
        public var mode: OpenAI.BetaToolChoiceAllowed.Mode
        public var tools: [JSON]

        public init(mode: OpenAI.BetaToolChoiceAllowed.Mode, tools: [JSON]) {
            self.mode = mode
            self.tools = tools
            self.type = .allowedTools
        }

        private init(type: OpenAI.BetaToolChoiceAllowed.TypeValue, mode: OpenAI.BetaToolChoiceAllowed.Mode, tools: [JSON]) {
            self.type = type
            self.mode = mode
            self.tools = tools
        }
    }
}

extension OpenAI.BetaToolChoiceAllowed.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaToolChoiceAllowed.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaToolChoiceAllowed {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case allowedTools = "allowed_tools"
    }
}

extension OpenAI.BetaToolChoiceAllowed {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case required
        case other(String)
    }
}
