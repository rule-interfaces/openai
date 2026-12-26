public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationTargetResourceExistingSession: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AutomationTargetResourceExistingSession.TypeValue
        public var sessionId: String
        public var instructions: String

        public init(sessionId: String, instructions: String) {
            self.sessionId = sessionId
            self.instructions = instructions
            self.type = .existingSession
        }

        private init(type: OpenAI.AutomationTargetResourceExistingSession.TypeValue, sessionId: String, instructions: String) {
            self.type = type
            self.sessionId = sessionId
            self.instructions = instructions
        }
    }
}

extension OpenAI.AutomationTargetResourceExistingSession.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AutomationTargetResourceExistingSession {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case existingSession = "existing_session"
    }
}
