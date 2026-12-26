public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaProgramToolCallCallerParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaProgramToolCallCallerParam.TypeValue
        public var callerId: String

        public init(callerId: String) {
            self.callerId = callerId
            self.type = .program
        }

        private init(type: OpenAI.BetaProgramToolCallCallerParam.TypeValue, callerId: String) {
            self.type = type
            self.callerId = callerId
        }
    }
}

extension OpenAI.BetaProgramToolCallCallerParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaProgramToolCallCallerParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case program
    }
}
