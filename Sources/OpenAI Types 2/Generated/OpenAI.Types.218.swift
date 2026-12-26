public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunToolCallObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.RunToolCallObject.TypeValue
        public var function: OpenAI.RunToolCallObject.Function

        public init(id: String, function: OpenAI.RunToolCallObject.Function) {
            self.id = id
            self.function = function
            self.type = .function
        }

        private init(id: String, type: OpenAI.RunToolCallObject.TypeValue, function: OpenAI.RunToolCallObject.Function) {
            self.id = id
            self.type = type
            self.function = function
        }
    }
}

extension OpenAI.RunToolCallObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RunToolCallObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}

extension OpenAI.RunToolCallObject {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var arguments: String

        public init(name: String, arguments: String) {
            self.name = name
            self.arguments = arguments
        }
    }
}
