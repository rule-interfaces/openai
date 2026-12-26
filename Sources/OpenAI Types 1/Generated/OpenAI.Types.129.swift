public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionObject: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var parameters: JSON?
        public var strict: Bool?

        public init(name: String, description: String? = nil, parameters: JSON? = nil, strict: Bool? = nil) {
            self.name = name
            self.description = description
            self.parameters = parameters
            self.strict = strict
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchError: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var message: String?
        public var param: String?
        public var line: Int64?

        public init(code: String? = nil, message: String? = nil, param: String? = nil, line: Int64? = nil) {
            self.code = code
            self.message = message
            self.param = param
            self.line = line
        }
    }
}
