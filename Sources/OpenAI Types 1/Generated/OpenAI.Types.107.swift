public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClockToolParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ClockToolParam.TypeValue

        public init() {
            self.type = .clock
        }

        private init(type: OpenAI.ClockToolParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.ClockToolParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ClockToolParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clock
    }
}
