public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomToolChatCompletions: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var custom: OpenAI.CustomToolChatCompletions.Custom

        public init(type: String, custom: OpenAI.CustomToolChatCompletions.Custom) {
            self.type = type
            self.custom = custom
        }
    }
}

extension OpenAI.CustomToolChatCompletions.Custom.Format.ObjectValue.Grammar {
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

extension OpenAI.CustomToolChatCompletions.Custom.Format.ObjectValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Grammar: Hashable, Sendable, JSON.Coded {
        public var definition: String
        public var syntax: OpenAI.CustomToolChatCompletions.Custom.Format.ObjectValue.Grammar.Syntax

        public init(definition: String, syntax: OpenAI.CustomToolChatCompletions.Custom.Format.ObjectValue.Grammar.Syntax) {
            self.definition = definition
            self.syntax = syntax
        }
    }
}

extension OpenAI.CustomToolChatCompletions.Custom.Format {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI.CustomToolChatCompletions.Custom.Format {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var grammar: OpenAI.CustomToolChatCompletions.Custom.Format.ObjectValue.Grammar

        public init(type: String, grammar: OpenAI.CustomToolChatCompletions.Custom.Format.ObjectValue.Grammar) {
            self.type = type
            self.grammar = grammar
        }
    }
}

extension OpenAI.CustomToolChatCompletions.Custom {
    public enum Format: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.CustomToolChatCompletions.Custom.Format.Object)
        indirect case objectValue(OpenAI.CustomToolChatCompletions.Custom.Format.ObjectValue)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("grammar") { return .objectValue(try OpenAI.CustomToolChatCompletions.Custom.Format.ObjectValue.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("text") { return .object(try OpenAI.CustomToolChatCompletions.Custom.Format.Object.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try OpenAI.CustomToolChatCompletions.Custom.Format.Object.coder.json(value)
                    case .objectValue(let value): try OpenAI.CustomToolChatCompletions.Custom.Format.ObjectValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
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
