public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaClockCallItemParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaClockCallItemParam.TypeValue
        public var id: String
        public var callId: String

        public init(id: String, callId: String) {
            self.id = id
            self.callId = callId
            self.type = .clockCall
        }

        private init(type: OpenAI.BetaClockCallItemParam.TypeValue, id: String, callId: String) {
            self.type = type
            self.id = id
            self.callId = callId
        }
    }
}

extension OpenAI.BetaClockCallItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaClockCallItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clockCall = "clock_call"
    }
}
