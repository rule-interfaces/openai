public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseFormatText: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaResponseFormatText.TypeValue

        public init() {
            self.type = .text
        }

        private init(type: OpenAI.BetaResponseFormatText.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaResponseFormatText.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaResponseFormatText {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
