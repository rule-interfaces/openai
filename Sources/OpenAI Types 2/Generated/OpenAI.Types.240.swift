public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionTurnTraceResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.SessionTurnTraceResource.Object
        public var sessionId: String
        public var createdAt: Int64
        public var otlp: JSON

        public init(id: String, sessionId: String, createdAt: Int64, otlp: JSON) {
            self.id = id
            self.sessionId = sessionId
            self.createdAt = createdAt
            self.otlp = otlp
            self.object = .agentSessionTrace
        }

        private init(id: String, object: OpenAI.SessionTurnTraceResource.Object, sessionId: String, createdAt: Int64, otlp: JSON) {
            self.id = id
            self.object = object
            self.sessionId = sessionId
            self.createdAt = createdAt
            self.otlp = otlp
        }
    }
}

extension OpenAI.SessionTurnTraceResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.SessionTurnTraceResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentSessionTrace = "agent.session.trace"
    }
}
