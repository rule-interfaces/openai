public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextFormatResourceJsonSchema: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.TextFormatResourceJsonSchema.TypeValue
        public var schema: JSON

        public init(schema: JSON) {
            self.schema = schema
            self.type = .jsonSchema
        }

        private init(type: OpenAI.TextFormatResourceJsonSchema.TypeValue, schema: JSON) {
            self.type = type
            self.schema = schema
        }
    }
}

extension OpenAI.TextFormatResourceJsonSchema.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.TextFormatResourceJsonSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonSchema = "json_schema"
    }
}
