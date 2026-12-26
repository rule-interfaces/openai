public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextResponseFormatJsonSchema: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.TextResponseFormatJsonSchema.TypeValue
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

        private init(type: OpenAI.TextResponseFormatJsonSchema.TypeValue, name: String, schema: JSON, description: String?, strict: Bool?) {
            self.type = type
            self.name = name
            self.schema = schema
            self.description = description
            self.strict = strict
        }
    }
}

extension OpenAI.TextResponseFormatJsonSchema.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.TextResponseFormatJsonSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonSchema = "json_schema"
    }
}
