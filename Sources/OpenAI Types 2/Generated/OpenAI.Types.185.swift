public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Program: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.Program.TypeValue
        public var id: String
        public var callId: String
        public var code: String
        public var fingerprint: String

        public init(id: String, callId: String, code: String, fingerprint: String) {
            self.id = id
            self.callId = callId
            self.code = code
            self.fingerprint = fingerprint
            self.type = .program
        }

        private init(type: OpenAI.Program.TypeValue, id: String, callId: String, code: String, fingerprint: String) {
            self.type = type
            self.id = id
            self.callId = callId
            self.code = code
            self.fingerprint = fingerprint
        }
    }
}

extension OpenAI.Program.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.Program {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case program
    }
}
