import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSAMCategoryFlags: Hashable, Sendable, JSON.Coded {
        @Named("likely-csam")
        public var likelyCsam: Bool
        @Named("likely-csam/gen-ai")
        public var likelyCsamGenAi: Bool

        public init(likelyCsam: Bool, likelyCsamGenAi: Bool) {
            self.likelyCsam = likelyCsam
            self.likelyCsamGenAi = likelyCsamGenAi
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSAMCategoryScores: Hashable, Sendable, JSON.Coded {
        @Named("likely-csam")
        public var likelyCsam: Double
        @Named("likely-csam/gen-ai")
        public var likelyCsamGenAi: Double

        public init(likelyCsam: Double, likelyCsamGenAi: Double) {
            self.likelyCsam = likelyCsam
            self.likelyCsamGenAi = likelyCsamGenAi
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CSAMCategoryAppliedInputTypes: Hashable, Sendable, JSON.Coded {
        @Named("likely-csam")
        public var likelyCsam: [String]
        @Named("likely-csam/gen-ai")
        public var likelyCsamGenAi: [String]

        public init(likelyCsam: [String], likelyCsamGenAi: [String]) {
            self.likelyCsam = likelyCsam
            self.likelyCsamGenAi = likelyCsamGenAi
        }
    }
}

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

extension OpenAI.AuditLogActor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case session
        case apiKey
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "session": .session
                case "api_key": .apiKey
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .session: "session"
            case .apiKey: "api_key"
            case .other(let value): value
            }
        }
    }
}
