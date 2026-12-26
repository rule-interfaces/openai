public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomGrammarFormatParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CustomGrammarFormatParam.TypeValue
        public var syntax: OpenAI.CustomGrammarFormatParam.Syntax
        public var definition: String

        public init(syntax: OpenAI.CustomGrammarFormatParam.Syntax, definition: String) {
            self.syntax = syntax
            self.definition = definition
            self.type = .grammar
        }

        private init(type: OpenAI.CustomGrammarFormatParam.TypeValue, syntax: OpenAI.CustomGrammarFormatParam.Syntax, definition: String) {
            self.type = type
            self.syntax = syntax
            self.definition = definition
        }
    }
}

extension OpenAI.CustomGrammarFormatParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CustomGrammarFormatParam.Syntax {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lark": .lark
            case "regex": .regex
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lark: "lark"
        case .regex: "regex"
        case .other(let value): value
        }
    }
}

extension OpenAI.CustomGrammarFormatParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case grammar
    }
}

extension OpenAI.CustomGrammarFormatParam {
    public enum Syntax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lark
        case regex
        case other(String)
    }
}
