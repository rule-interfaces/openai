public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatJsonSchema: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseFormatJsonSchema.TypeValue
        public var jsonSchema: OpenAI.ResponseFormatJsonSchema.JsonSchema

        public init(jsonSchema: OpenAI.ResponseFormatJsonSchema.JsonSchema) {
            self.jsonSchema = jsonSchema
            self.type = .jsonSchema
        }

        private init(type: OpenAI.ResponseFormatJsonSchema.TypeValue, jsonSchema: OpenAI.ResponseFormatJsonSchema.JsonSchema) {
            self.type = type
            self.jsonSchema = jsonSchema
        }
    }
}

extension OpenAI.ResponseFormatJsonSchema.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseFormatJsonSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonSchema = "json_schema"
    }
}

extension OpenAI.ResponseFormatJsonSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonSchema: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var schema: JSON?
        public var strict: Bool?

        public init(name: String, description: String? = nil, schema: JSON? = nil, strict: Bool? = nil) {
            self.name = name
            self.description = description
            self.schema = schema
            self.strict = strict
        }
    }
}
