public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveFunctionToolInputParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveFunctionToolInputParam.TypeValue
        public var name: String
        public var description: String?
        public var parameters: JSON?
        public var strict: Bool?

        public init(name: String, description: String? = nil, parameters: JSON? = nil, strict: Bool? = nil) {
            self.name = name
            self.description = description
            self.parameters = parameters
            self.strict = strict
            self.type = .function
        }

        private init(type: OpenAI.LiveFunctionToolInputParam.TypeValue, name: String, description: String?, parameters: JSON?, strict: Bool?) {
            self.type = type
            self.name = name
            self.description = description
            self.parameters = parameters
            self.strict = strict
        }
    }
}

extension OpenAI.LiveFunctionToolInputParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveFunctionToolInputParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case function
    }
}
