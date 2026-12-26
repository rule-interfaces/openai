public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolChatCompletions: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CustomToolChatCompletions.TypeValue
        public var custom: OpenAI.CustomToolChatCompletions.Custom

        public init(custom: OpenAI.CustomToolChatCompletions.Custom) {
            self.custom = custom
            self.type = .custom
        }

        private init(type: OpenAI.CustomToolChatCompletions.TypeValue, custom: OpenAI.CustomToolChatCompletions.Custom) {
            self.type = type
            self.custom = custom
        }
    }
}

extension OpenAI.CustomToolChatCompletions.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CustomToolChatCompletions.Custom.Format.TextFormat.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CustomToolChatCompletions.Custom.Format.TextFormat {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}

extension OpenAI.CustomToolChatCompletions.Custom.Format.GrammarFormat.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.CustomToolChatCompletions.Custom.Format.GrammarFormat.Grammar.Syntax {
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

extension OpenAI.CustomToolChatCompletions.Custom.Format.GrammarFormat.Grammar {
    public enum Syntax: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lark
        case regex
        case other(String)
    }
}

extension OpenAI.CustomToolChatCompletions.Custom.Format.GrammarFormat {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case grammar
    }
}

extension OpenAI.CustomToolChatCompletions.Custom.Format.GrammarFormat {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Grammar: Hashable, Sendable, JSON.Coded {
        public var definition: String
        public var syntax: OpenAI.CustomToolChatCompletions.Custom.Format.GrammarFormat.Grammar.Syntax

        public init(definition: String, syntax: OpenAI.CustomToolChatCompletions.Custom.Format.GrammarFormat.Grammar.Syntax) {
            self.definition = definition
            self.syntax = syntax
        }
    }
}

extension OpenAI.CustomToolChatCompletions.Custom.Format {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("grammar") { return .grammarFormat(try OpenAI.CustomToolChatCompletions.Custom.Format.GrammarFormat.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .textFormat(try OpenAI.CustomToolChatCompletions.Custom.Format.TextFormat.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textFormat(let value): try OpenAI.CustomToolChatCompletions.Custom.Format.TextFormat.coder.json(value)
                case .grammarFormat(let value): try OpenAI.CustomToolChatCompletions.Custom.Format.GrammarFormat.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.CustomToolChatCompletions.Custom.Format {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextFormat: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CustomToolChatCompletions.Custom.Format.TextFormat.TypeValue

        public init() {
            self.type = .text
        }

        private init(type: OpenAI.CustomToolChatCompletions.Custom.Format.TextFormat.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.CustomToolChatCompletions.Custom.Format {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrammarFormat: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.CustomToolChatCompletions.Custom.Format.GrammarFormat.TypeValue
        public var grammar: OpenAI.CustomToolChatCompletions.Custom.Format.GrammarFormat.Grammar

        public init(grammar: OpenAI.CustomToolChatCompletions.Custom.Format.GrammarFormat.Grammar) {
            self.grammar = grammar
            self.type = .grammar
        }

        private init(type: OpenAI.CustomToolChatCompletions.Custom.Format.GrammarFormat.TypeValue, grammar: OpenAI.CustomToolChatCompletions.Custom.Format.GrammarFormat.Grammar) {
            self.type = type
            self.grammar = grammar
        }
    }
}

extension OpenAI.CustomToolChatCompletions.Custom {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case textFormat(OpenAI.CustomToolChatCompletions.Custom.Format.TextFormat)
        indirect case grammarFormat(OpenAI.CustomToolChatCompletions.Custom.Format.GrammarFormat)
        case other(JSON)
    }
}

extension OpenAI.CustomToolChatCompletions {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension OpenAI.CustomToolChatCompletions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var format: OpenAI.CustomToolChatCompletions.Custom.Format?

        public init(name: String, description: String? = nil, format: OpenAI.CustomToolChatCompletions.Custom.Format? = nil) {
            self.name = name
            self.description = description
            self.format = format
        }
    }
}
