import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAIContracts2.Responses {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Compact: Compact.Interface, Sendable {
        public protocol Interface {
            func createBeta(
                _ headers: OpenAIContracts2.Responses.Compact.Request.CreateBetaHeaders,
                _ request: OpenAIContracts2.Responses.Compact.Request.CreateBeta
            ) async throws(OpenAI.Failure) -> OpenAI.BetaCompactResource
            func create(_ request: OpenAIContracts2.Responses.Compact.Request.Create) async throws(OpenAI.Failure) -> OpenAI.CompactResource
        }
    }
}

extension OpenAIContracts2.Responses.Compact: HTTP.Interface {}

extension OpenAIContracts2.Responses.Compact.CreateBeta: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/responses/compact"
        HTTP.Query.Pair("beta", "true")
        HTTP.Header.record(OpenAIContracts2.Responses.Compact.Request.CreateBetaHeaders.self)
        HTTP.Body.json(OpenAIContracts2.Responses.Compact.Request.CreateBeta.self)
    }
}

extension OpenAIContracts2.Responses.Compact.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/responses/compact"
        HTTP.Body.json(OpenAIContracts2.Responses.Compact.Request.Create.self)
    }
}

extension OpenAIContracts2.Responses.Compact {
    public enum Request {}
}

extension OpenAIContracts2.Responses.Compact.Request {
    public struct CreateBetaHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var openaiBeta: [String]?

        public init(openaiBeta: [String]? = nil) {
            self.openaiBeta = openaiBeta
        }
    }
}

extension OpenAIContracts2.Responses.Compact.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBeta: Hashable, Sendable, JSON.Coded {
        public var model: OpenAI.BetaModelIdsCompaction?
        public var input: OpenAI.BetaInputParam?
        public var previousResponseId: String?
        public var instructions: String?
        public var safetyIdentifier: String?
        public var tools: [OpenAI.BetaTool]?
        public var reasoning: OpenAI.BetaReasoning?
        public var image: OpenAI.BetaImageOptionsParam?
        public var promptCacheKey: String?
        public var promptCacheRetention: OpenAIContracts2.Responses.Compact.Request.CreateBeta.PromptCacheRetention?
        public var promptCacheOptions: OpenAI.BetaPromptCacheOptionsParam?
        public var serviceTier: OpenAIContracts2.Responses.Compact.Request.CreateBeta.ServiceTier?

        public init(
            model: OpenAI.BetaModelIdsCompaction? = nil,
            input: OpenAI.BetaInputParam? = nil,
            previousResponseId: String? = nil,
            instructions: String? = nil,
            safetyIdentifier: String? = nil,
            tools: [OpenAI.BetaTool]? = nil,
            reasoning: OpenAI.BetaReasoning? = nil,
            image: OpenAI.BetaImageOptionsParam? = nil,
            promptCacheKey: String? = nil,
            promptCacheRetention: OpenAIContracts2.Responses.Compact.Request.CreateBeta.PromptCacheRetention? = nil,
            promptCacheOptions: OpenAI.BetaPromptCacheOptionsParam? = nil,
            serviceTier: OpenAIContracts2.Responses.Compact.Request.CreateBeta.ServiceTier? = nil
        ) {
            self.model = model
            self.input = input
            self.previousResponseId = previousResponseId
            self.instructions = instructions
            self.safetyIdentifier = safetyIdentifier
            self.tools = tools
            self.reasoning = reasoning
            self.image = image
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.promptCacheOptions = promptCacheOptions
            self.serviceTier = serviceTier
        }
    }
}

extension OpenAIContracts2.Responses.Compact.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: OpenAI.ModelIdsCompaction?
        public var input: OpenAI.InputParam?
        public var previousResponseId: String?
        public var instructions: String?
        public var safetyIdentifier: String?
        public var tools: [OpenAI.Tool]?
        public var reasoning: OpenAI.Reasoning?
        public var image: OpenAI.ImageOptionsParam?
        public var promptCacheKey: String?
        public var promptCacheRetention: OpenAIContracts2.Responses.Compact.Request.Create.PromptCacheRetention?
        public var promptCacheOptions: OpenAI.PromptCacheOptionsParam?
        public var serviceTier: OpenAIContracts2.Responses.Compact.Request.Create.ServiceTier?

        public init(
            model: OpenAI.ModelIdsCompaction? = nil,
            input: OpenAI.InputParam? = nil,
            previousResponseId: String? = nil,
            instructions: String? = nil,
            safetyIdentifier: String? = nil,
            tools: [OpenAI.Tool]? = nil,
            reasoning: OpenAI.Reasoning? = nil,
            image: OpenAI.ImageOptionsParam? = nil,
            promptCacheKey: String? = nil,
            promptCacheRetention: OpenAIContracts2.Responses.Compact.Request.Create.PromptCacheRetention? = nil,
            promptCacheOptions: OpenAI.PromptCacheOptionsParam? = nil,
            serviceTier: OpenAIContracts2.Responses.Compact.Request.Create.ServiceTier? = nil
        ) {
            self.model = model
            self.input = input
            self.previousResponseId = previousResponseId
            self.instructions = instructions
            self.safetyIdentifier = safetyIdentifier
            self.tools = tools
            self.reasoning = reasoning
            self.image = image
            self.promptCacheKey = promptCacheKey
            self.promptCacheRetention = promptCacheRetention
            self.promptCacheOptions = promptCacheOptions
            self.serviceTier = serviceTier
        }
    }
}

extension OpenAIContracts2.Responses.Compact.Request.CreateBetaHeaders {
    public static var names: [String] { ["openai-beta"] }
    public static var lists: [String] { ["openai-beta"] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(openaiBeta: values.openaiBeta)
    }

    public var values: Values { .init(openaiBeta: openaiBeta) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenAIContracts2.Responses.Compact.Request.CreateBetaHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("openai-beta")
        public var openaiBeta: [String]?

        public init(openaiBeta: [String]? = nil) {
            self.openaiBeta = openaiBeta
        }
    }
}

extension OpenAIContracts2.Responses.Compact.Request.CreateBeta.PromptCacheRetention {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_memory": .inMemory
            case "24h": ._24H
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inMemory: "in_memory"
        case ._24H: "24h"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Responses.Compact.Request.CreateBeta.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "default": .`default`
            case "fast": .fast
            case "flex": .flex
            case "priority": .priority
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .`default`: "default"
        case .fast: "fast"
        case .flex: "flex"
        case .priority: "priority"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Responses.Compact.Request.CreateBeta {
    public enum PromptCacheRetention: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inMemory
        case _24H
        case other(String)
    }
}

extension OpenAIContracts2.Responses.Compact.Request.CreateBeta {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case `default`
        case fast
        case flex
        case priority
        case other(String)
    }
}

extension OpenAIContracts2.Responses.Compact.Request.Create.PromptCacheRetention {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_memory": .inMemory
            case "24h": ._24H
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inMemory: "in_memory"
        case ._24H: "24h"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Responses.Compact.Request.Create.ServiceTier {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "default": .`default`
            case "fast": .fast
            case "flex": .flex
            case "priority": .priority
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .`default`: "default"
        case .fast: "fast"
        case .flex: "flex"
        case .priority: "priority"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Responses.Compact.Request.Create {
    public enum PromptCacheRetention: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inMemory
        case _24H
        case other(String)
    }
}

extension OpenAIContracts2.Responses.Compact.Request.Create {
    public enum ServiceTier: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case `default`
        case fast
        case flex
        case priority
        case other(String)
    }
}
