public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaDirectToolCallCallerParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaDirectToolCallCallerParam.TypeValue

        public init() {
            self.type = .direct
        }

        private init(type: OpenAI.BetaDirectToolCallCallerParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaDirectToolCallCallerParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaDirectToolCallCallerParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case direct
    }
}
