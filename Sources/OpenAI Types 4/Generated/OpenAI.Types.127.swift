public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEventError: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.SessionEventError.TypeValue
        public var eventId: String
        public var sessionId: String
        public var error: OpenAI.SessionErrorResource
        public var obfuscation: String?

        public init(eventId: String, sessionId: String, error: OpenAI.SessionErrorResource, obfuscation: String? = nil) {
            self.eventId = eventId
            self.sessionId = sessionId
            self.error = error
            self.obfuscation = obfuscation
            self.type = .error
        }

        private init(type: OpenAI.SessionEventError.TypeValue, eventId: String, sessionId: String, error: OpenAI.SessionErrorResource, obfuscation: String?) {
            self.type = type
            self.eventId = eventId
            self.sessionId = sessionId
            self.error = error
            self.obfuscation = obfuscation
        }
    }
}

extension OpenAI.SessionEventError.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.SessionEventError {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case error
    }
}
