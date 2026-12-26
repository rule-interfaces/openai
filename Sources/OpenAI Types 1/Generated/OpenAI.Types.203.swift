public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCustomTextFormatParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaCustomTextFormatParam.TypeValue

        public init() {
            self.type = .text
        }

        private init(type: OpenAI.BetaCustomTextFormatParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaCustomTextFormatParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaCustomTextFormatParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
