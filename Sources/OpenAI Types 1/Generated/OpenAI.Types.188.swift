public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutomationTargetParamExistingSession: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.AutomationTargetParamExistingSession.TypeValue
        public var sessionId: String
        public var instructions: String

        public init(sessionId: String, instructions: String) {
            self.sessionId = sessionId
            self.instructions = instructions
            self.type = .existingSession
        }

        private init(type: OpenAI.AutomationTargetParamExistingSession.TypeValue, sessionId: String, instructions: String) {
            self.type = type
            self.sessionId = sessionId
            self.instructions = instructions
        }
    }
}

extension OpenAI.AutomationTargetParamExistingSession.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.AutomationTargetParamExistingSession {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case existingSession = "existing_session"
    }
}
