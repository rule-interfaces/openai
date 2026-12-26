public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaTextResponseFormatJsonSchema: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaTextResponseFormatJsonSchema.TypeValue
        public var name: String
        public var schema: JSON
        public var description: String?
        public var strict: Bool?

        public init(name: String, schema: JSON, description: String? = nil, strict: Bool? = nil) {
            self.name = name
            self.schema = schema
            self.description = description
            self.strict = strict
            self.type = .jsonSchema
        }

        private init(type: OpenAI.BetaTextResponseFormatJsonSchema.TypeValue, name: String, schema: JSON, description: String?, strict: Bool?) {
            self.type = type
            self.name = name
            self.schema = schema
            self.description = description
            self.strict = strict
        }
    }
}

extension OpenAI.BetaTextResponseFormatJsonSchema.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaTextResponseFormatJsonSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonSchema = "json_schema"
    }
}
