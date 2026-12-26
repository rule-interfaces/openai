public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaDirectToolCallCaller: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaDirectToolCallCaller.TypeValue

        public init() {
            self.type = .direct
        }

        private init(type: OpenAI.BetaDirectToolCallCaller.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaDirectToolCallCaller.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaDirectToolCallCaller {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case direct
    }
}
