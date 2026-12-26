public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionAllowedTools: Hashable, Sendable, JSON.Coded {
        public var mode: OpenAI.ChatCompletionAllowedTools.Mode
        public var tools: [JSON]

        public init(mode: OpenAI.ChatCompletionAllowedTools.Mode, tools: [JSON]) {
            self.mode = mode
            self.tools = tools
        }
    }
}

extension OpenAI.ChatCompletionAllowedTools.Mode {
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

extension OpenAI.ChatCompletionAllowedTools {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case required
        case other(String)
    }
}
