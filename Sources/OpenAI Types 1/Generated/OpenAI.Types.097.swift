public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaClockToolParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaClockToolParam.TypeValue

        public init() {
            self.type = .clock
        }

        private init(type: OpenAI.BetaClockToolParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.BetaClockToolParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaClockToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clock
    }
}
