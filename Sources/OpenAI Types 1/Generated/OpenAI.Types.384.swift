public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaProgramToolCallCaller: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaProgramToolCallCaller.TypeValue
        public var callerId: String

        public init(callerId: String) {
            self.callerId = callerId
            self.type = .program
        }

        private init(type: OpenAI.BetaProgramToolCallCaller.TypeValue, callerId: String) {
            self.type = type
            self.callerId = callerId
        }
    }
}

extension OpenAI.BetaProgramToolCallCaller.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaProgramToolCallCaller {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case program
    }
}
