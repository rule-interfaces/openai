public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseFormatJsonObject: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseFormatJsonObject.TypeValue

        public init() {
            self.type = .jsonObject
        }

        private init(type: OpenAI.BetaResponseFormatJsonObject.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaResponseFormatJsonObject.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseFormatJsonObject {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jsonObject = "json_object"
    }
}
