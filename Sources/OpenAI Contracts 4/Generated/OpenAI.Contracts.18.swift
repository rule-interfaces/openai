import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAIContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Decisions: Decisions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts4.Decisions.Request.Create) async throws(OpenAI.Failure) -> OpenAI.DecisionResponse
        }
    }
}

extension OpenAIContracts4.Decisions: HTTP.Interface {}

extension OpenAIContracts4.Decisions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/decisions"
        HTTP.Body.json(OpenAIContracts4.Decisions.Request.Create.self)
    }
}

extension OpenAIContracts4.Decisions {
    public enum Request {}
}

extension OpenAIContracts4.Decisions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var input: OpenAI.DecisionInput
        public var questions: [OpenAI.QuestionParam]
        public var safetyIdentifier: String?
        public var promptCacheKey: String?
        public var promptCacheOptions: OpenAIContracts4.Decisions.Request.Create.PromptCacheOptions?

        public init(
            model: String,
            input: OpenAI.DecisionInput,
            questions: [OpenAI.QuestionParam],
            safetyIdentifier: String? = nil,
            promptCacheKey: String? = nil,
            promptCacheOptions: OpenAIContracts4.Decisions.Request.Create.PromptCacheOptions? = nil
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

extension OpenAIContracts4.Decisions.Request.Create.PromptCacheOptions.Ttl {
    public var description: String { rawValue }
}

extension OpenAIContracts4.Decisions.Request.Create.PromptCacheOptions.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "implicit": .implicit
            case "explicit": .explicit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .implicit: "implicit"
        case .explicit: "explicit"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts4.Decisions.Request.Create.PromptCacheOptions {
    public enum Ttl: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case _30M = "30m"
    }
}

extension OpenAIContracts4.Decisions.Request.Create.PromptCacheOptions {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case implicit
        case explicit
        case other(String)
    }
}

extension OpenAIContracts4.Decisions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromptCacheOptions: Hashable, Sendable, JSON.Coded {
        @Absent(OpenAIContracts4.Decisions.Request.Create.PromptCacheOptions.Ttl._30M)
        public let ttl: OpenAIContracts4.Decisions.Request.Create.PromptCacheOptions.Ttl
        public var mode: OpenAIContracts4.Decisions.Request.Create.PromptCacheOptions.Mode?

        public init(mode: OpenAIContracts4.Decisions.Request.Create.PromptCacheOptions.Mode? = nil) {
            self.mode = mode
            self.ttl = ._30M
        }

        private init(ttl: OpenAIContracts4.Decisions.Request.Create.PromptCacheOptions.Ttl, mode: OpenAIContracts4.Decisions.Request.Create.PromptCacheOptions.Mode?) {
            self.ttl = ttl
            self.mode = mode
        }
    }
}
