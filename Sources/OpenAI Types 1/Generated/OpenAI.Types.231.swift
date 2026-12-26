public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClockCallItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ClockCallItemParam.TypeValue
        public var id: String
        public var callId: String

        public init(id: String, callId: String) {
            self.id = id
            self.callId = callId
            self.type = .clockCall
        }

        private init(type: OpenAI.ClockCallItemParam.TypeValue, id: String, callId: String) {
            self.type = type
            self.id = id
            self.callId = callId
        }
    }
}

extension OpenAI.ClockCallItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ClockCallItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clockCall = "clock_call"
    }
}
