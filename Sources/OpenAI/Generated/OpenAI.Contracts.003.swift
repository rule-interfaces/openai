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

extension OpenAI.API.Responses {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct InputTokens: InputTokens.Interface, Sendable {
        public protocol Interface {
            func createBeta(
                _ headers: OpenAI.API.Responses.InputTokens.Request.CreateBetaHeaders,
                _ request: OpenAI.API.Responses.InputTokens.Request.CreateBeta
            ) async throws(OpenAI.Failure) -> OpenAI.BetaTokenCountsResource
            func create(_ request: OpenAI.API.Responses.InputTokens.Request.Create) async throws(OpenAI.Failure) -> OpenAI.TokenCountsResource
        }
    }
}

extension OpenAI.API.Responses.InputTokens: HTTP.Interface {}

extension OpenAI.API.Responses.InputTokens.CreateBeta: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/responses/input_tokens"
        HTTP.Query.Pair("beta", "true")
        HTTP.Header.record(OpenAI.API.Responses.InputTokens.Request.CreateBetaHeaders.self)
        HTTP.Body.json(OpenAI.API.Responses.InputTokens.Request.CreateBeta.self)
    }
}

extension OpenAI.API.Responses.InputTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/responses/input_tokens"
        HTTP.Body.json(OpenAI.API.Responses.InputTokens.Request.Create.self)
    }
}

extension OpenAI.API.Responses.InputTokens {
    public enum Request {}
}

extension OpenAI.API.Responses.InputTokens.Request {
    public struct CreateBetaHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var openaiBeta: [String]?

        public init(openaiBeta: [String]? = nil) {
            self.openaiBeta = openaiBeta
        }

        public static var names: [String] { ["openai-beta"] }
        public static var lists: [String] { ["openai-beta"] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(openaiBeta: values.openaiBeta)
        }

        public var values: Values { .init(openaiBeta: openaiBeta) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("openai-beta")
            public var openaiBeta: [String]?

            public init(openaiBeta: [String]? = nil) {
                self.openaiBeta = openaiBeta
            }
        }
    }
}

extension OpenAI.API.Responses.InputTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBeta: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var accessPrograms: OpenAI.BetaTokenCountAccessProgramsParam?
        public var input: OpenAI.API.Responses.InputTokens.Request.CreateBeta.Input?
        public var previousResponseId: String?
        public var tools: [OpenAI.BetaResponseContextTool]?
        public var text: OpenAI.BetaResponseTextParam?
        public var reasoning: OpenAI.BetaReasoning?
        public var truncation: OpenAI.API.Responses.InputTokens.Request.CreateBeta.Truncation?
        public var instructions: String?
        public var personality: OpenAI.BetaPersonalityEnum?
        public var conversation: OpenAI.BetaConversationParam?
        public var toolChoice: OpenAI.BetaToolChoiceParam?
        public var parallelToolCalls: Bool?

        public init(
            model: String? = nil,
            accessPrograms: OpenAI.BetaTokenCountAccessProgramsParam? = nil,
            input: OpenAI.API.Responses.InputTokens.Request.CreateBeta.Input? = nil,
            previousResponseId: String? = nil,
            tools: [OpenAI.BetaResponseContextTool]? = nil,
            text: OpenAI.BetaResponseTextParam? = nil,
            reasoning: OpenAI.BetaReasoning? = nil,
            truncation: OpenAI.API.Responses.InputTokens.Request.CreateBeta.Truncation? = nil,
            instructions: String? = nil,
            personality: OpenAI.BetaPersonalityEnum? = nil,
            conversation: OpenAI.BetaConversationParam? = nil,
            toolChoice: OpenAI.BetaToolChoiceParam? = nil,
            parallelToolCalls: Bool? = nil
        ) {
            self.model = model
            self.accessPrograms = accessPrograms
            self.input = input
            self.previousResponseId = previousResponseId
            self.tools = tools
            self.text = text
            self.reasoning = reasoning
            self.truncation = truncation
            self.instructions = instructions
            self.personality = personality
            self.conversation = conversation
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
        }
    }
}

extension OpenAI.API.Responses.InputTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var accessPrograms: OpenAI.TokenCountAccessProgramsParam?
        public var input: OpenAI.API.Responses.InputTokens.Request.Create.Input?
        public var previousResponseId: String?
        public var tools: [OpenAI.ResponseContextTool]?
        public var text: OpenAI.ResponseTextParam?
        public var reasoning: OpenAI.Reasoning?
        public var truncation: OpenAI.API.Responses.InputTokens.Request.Create.Truncation?
        public var instructions: String?
        public var personality: OpenAI.PersonalityEnum?
        public var conversation: OpenAI.ConversationParam?
        public var toolChoice: OpenAI.ToolChoiceParam?
        public var parallelToolCalls: Bool?

        public init(
            model: String? = nil,
            accessPrograms: OpenAI.TokenCountAccessProgramsParam? = nil,
            input: OpenAI.API.Responses.InputTokens.Request.Create.Input? = nil,
            previousResponseId: String? = nil,
            tools: [OpenAI.ResponseContextTool]? = nil,
            text: OpenAI.ResponseTextParam? = nil,
            reasoning: OpenAI.Reasoning? = nil,
            truncation: OpenAI.API.Responses.InputTokens.Request.Create.Truncation? = nil,
            instructions: String? = nil,
            personality: OpenAI.PersonalityEnum? = nil,
            conversation: OpenAI.ConversationParam? = nil,
            toolChoice: OpenAI.ToolChoiceParam? = nil,
            parallelToolCalls: Bool? = nil
        ) {
            self.model = model
            self.accessPrograms = accessPrograms
            self.input = input
            self.previousResponseId = previousResponseId
            self.tools = tools
            self.text = text
            self.reasoning = reasoning
            self.truncation = truncation
            self.instructions = instructions
            self.personality = personality
            self.conversation = conversation
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
        }
    }
}

extension OpenAI.API.Responses.InputTokens.Request.CreateBeta.Input {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.BetaInputItem)
        indirect case betaResponsesFunctionCallOutputItemParam(OpenAI.BetaResponsesFunctionCallOutputItemParam)
        indirect case betaResponsesCustomToolCallOutputItemParam(OpenAI.BetaResponsesCustomToolCallOutputItemParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("custom_tool_call_output") {
                        return .betaResponsesCustomToolCallOutputItemParam(try OpenAI.BetaResponsesCustomToolCallOutputItemParam.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("function_call_output") {
                        return .betaResponsesFunctionCallOutputItemParam(try OpenAI.BetaResponsesFunctionCallOutputItemParam.coder.parse(json: json))
                    }
                    if true { return .any(try OpenAI.BetaInputItem.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try OpenAI.BetaInputItem.coder.json(value)
                    case .betaResponsesFunctionCallOutputItemParam(let value): try OpenAI.BetaResponsesFunctionCallOutputItemParam.coder.json(value)
                    case .betaResponsesCustomToolCallOutputItemParam(let value): try OpenAI.BetaResponsesCustomToolCallOutputItemParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Responses.InputTokens.Request.CreateBeta {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.API.Responses.InputTokens.Request.CreateBeta.Input.List])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.API.Responses.InputTokens.Request.CreateBeta.Input.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.API.Responses.InputTokens.Request.CreateBeta.Input.List.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Responses.InputTokens.Request.CreateBeta {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Responses.InputTokens.Request.Create.Input {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.InputItem)
        indirect case responsesFunctionCallOutputItemParam(OpenAI.ResponsesFunctionCallOutputItemParam)
        indirect case responsesCustomToolCallOutputItemParam(OpenAI.ResponsesCustomToolCallOutputItemParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("custom_tool_call_output") {
                        return .responsesCustomToolCallOutputItemParam(try OpenAI.ResponsesCustomToolCallOutputItemParam.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("function_call_output") {
                        return .responsesFunctionCallOutputItemParam(try OpenAI.ResponsesFunctionCallOutputItemParam.coder.parse(json: json))
                    }
                    if true { return .any(try OpenAI.InputItem.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try OpenAI.InputItem.coder.json(value)
                    case .responsesFunctionCallOutputItemParam(let value): try OpenAI.ResponsesFunctionCallOutputItemParam.coder.json(value)
                    case .responsesCustomToolCallOutputItemParam(let value): try OpenAI.ResponsesCustomToolCallOutputItemParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Responses.InputTokens.Request.Create {
    public enum Input: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([OpenAI.API.Responses.InputTokens.Request.Create.Input.List])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray { return .list(try JSON.Array(OpenAI.API.Responses.InputTokens.Request.Create.Input.List.coder).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(OpenAI.API.Responses.InputTokens.Request.Create.Input.List.coder).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Responses.InputTokens.Request.Create {
    public enum Truncation: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}
