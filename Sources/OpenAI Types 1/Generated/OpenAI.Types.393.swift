public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaTypeParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaTypeParam.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .type
        }

        private init(type: OpenAI.BetaTypeParam.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension OpenAI.BetaTypeParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaTypeParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case type
    }
}
