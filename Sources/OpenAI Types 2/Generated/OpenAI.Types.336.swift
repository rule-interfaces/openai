public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgramToolCallCaller: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ProgramToolCallCaller.TypeValue
        public var callerId: String

        public init(callerId: String) {
            self.callerId = callerId
            self.type = .program
        }

        private init(type: OpenAI.ProgramToolCallCaller.TypeValue, callerId: String) {
            self.type = type
            self.callerId = callerId
        }
    }
}

extension OpenAI.ProgramToolCallCaller.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ProgramToolCallCaller {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case program
    }
}
