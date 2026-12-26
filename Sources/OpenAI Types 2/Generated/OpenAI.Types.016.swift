public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFormatJsonObject: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ResponseFormatJsonObject.TypeValue

        public init() {
            self.type = .jsonObject
        }

        private init(type: OpenAI.ResponseFormatJsonObject.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.ResponseFormatJsonObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ResponseFormatJsonObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonObject = "json_object"
    }
}
