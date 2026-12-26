public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaWaitParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaWaitParam.TypeValue

        public init() {
            self.type = .wait
        }

        private init(type: OpenAI.BetaWaitParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaWaitParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaWaitParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case wait
    }
}
