public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProgramItemParam: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: OpenAI.ProgramItemParam.TypeValue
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

        private init(id: String, type: OpenAI.ProgramItemParam.TypeValue, callId: String, code: String, fingerprint: String) {
            self.id = id
            self.type = type
            self.callId = callId
            self.code = code
            self.fingerprint = fingerprint
        }
    }
}

extension OpenAI.ProgramItemParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ProgramItemParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case program
    }
}
