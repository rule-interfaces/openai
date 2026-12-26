public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogActor: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.AuditLogActor.TypeValue?
        public var session: OpenAI.AuditLogActorSession?
        public var apiKey: OpenAI.AuditLogActorApiKey?

        public init(type: OpenAI.AuditLogActor.TypeValue? = nil, session: OpenAI.AuditLogActorSession? = nil, apiKey: OpenAI.AuditLogActorApiKey? = nil) {
            self.type = type
            self.session = session
            self.apiKey = apiKey
        }
    }
}

extension OpenAI.AuditLogActor.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "session": .session
            case "api_key": .apiKey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .session: "session"
        case .apiKey: "api_key"
        case .other(let value): value
        }
    }
}

extension OpenAI.AuditLogActor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case session
        case apiKey
        case other(String)
    }
}
