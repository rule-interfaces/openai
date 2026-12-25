public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Decisions: Decisions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.Decisions.Request.Create) async throws(OpenAI.Failure) -> OpenAI.DecisionResponse
        }
    }
}

extension OpenAI.API.Decisions: HTTP.Interface {}

extension OpenAI.API.Decisions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/decisions"
        HTTP.Body.json(OpenAI.API.Decisions.Request.Create.self)
    }
}

extension OpenAI.API.Decisions {
    public enum Request {}
}

extension OpenAI.API.Decisions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var input: OpenAI.DecisionInput
        public var questions: [OpenAI.QuestionParam]
        public var safetyIdentifier: String?
        public var promptCacheKey: String?
        public var promptCacheOptions: OpenAI.API.Decisions.Request.Create.PromptCacheOptions?

        public init(
            model: String,
            input: OpenAI.DecisionInput,
            questions: [OpenAI.QuestionParam],
            safetyIdentifier: String? = nil,
            promptCacheKey: String? = nil,
            promptCacheOptions: OpenAI.API.Decisions.Request.Create.PromptCacheOptions? = nil
        ) {
            self.model = model
            self.input = input
            self.questions = questions
            self.safetyIdentifier = safetyIdentifier
            self.promptCacheKey = promptCacheKey
            self.promptCacheOptions = promptCacheOptions
        }
    }
}

extension OpenAI.API.Decisions.Request.Create.PromptCacheOptions {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case implicit
        case explicit
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "implicit": .implicit
                case "explicit": .explicit
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .implicit: "implicit"
            case .explicit: "explicit"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Decisions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheOptions: Hashable, Sendable, JSON.Coded {
        public var ttl: String?
        public var mode: OpenAI.API.Decisions.Request.Create.PromptCacheOptions.Mode?

        public init(ttl: String? = nil, mode: OpenAI.API.Decisions.Request.Create.PromptCacheOptions.Mode? = nil) {
            self.ttl = ttl
            self.mode = mode
        }
    }
}
