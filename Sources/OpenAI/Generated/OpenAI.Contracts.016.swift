public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Completions: Completions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.Completions.Request.Create) async throws(OpenAI.Failure) -> OpenAI.CreateCompletionResponse
        }
    }
}

extension OpenAI.API.Completions: HTTP.Interface {}

extension OpenAI.API.Completions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/completions"
        HTTP.Body.json(OpenAI.API.Completions.Request.Create.self)
    }
}

extension OpenAI.API.Completions {
    public enum Request {}
}

extension OpenAI.API.Completions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: OpenAI.API.Completions.Request.Create.Model
        public var prompt: OpenAI.API.Completions.Request.Create.Prompt?
        public var bestOf: Int64?
        public var echo: Bool?
        public var frequencyPenalty: Double?
        public var logitBias: [String: Int64]?
        public var logprobs: Int64?
        public var maxTokens: Int64?
        public var n: Int64?
        public var presencePenalty: Double?
        public var seed: Int64?
        public var stop: OpenAI.StopConfiguration?
        public var stream: Bool?
        public var streamOptions: OpenAI.API.Completions.Request.Create.StreamOptions?
        public var suffix: String?
        public var temperature: Double?
        public var topP: Double?
        public var user: String?

        public init(
            model: OpenAI.API.Completions.Request.Create.Model,
            prompt: OpenAI.API.Completions.Request.Create.Prompt? = nil,
            bestOf: Int64? = nil,
            echo: Bool? = nil,
            frequencyPenalty: Double? = nil,
            logitBias: [String: Int64]? = nil,
            logprobs: Int64? = nil,
            maxTokens: Int64? = nil,
            n: Int64? = nil,
            presencePenalty: Double? = nil,
            seed: Int64? = nil,
            stop: OpenAI.StopConfiguration? = nil,
            stream: Bool? = nil,
            streamOptions: OpenAI.API.Completions.Request.Create.StreamOptions? = nil,
            suffix: String? = nil,
            temperature: Double? = nil,
            topP: Double? = nil,
            user: String? = nil
        ) {
            self.model = model
            self.prompt = prompt
            self.bestOf = bestOf
            self.echo = echo
            self.frequencyPenalty = frequencyPenalty
            self.logitBias = logitBias
            self.logprobs = logprobs
            self.maxTokens = maxTokens
            self.n = n
            self.presencePenalty = presencePenalty
            self.seed = seed
            self.stop = stop
            self.stream = stream
            self.streamOptions = streamOptions
            self.suffix = suffix
            self.temperature = temperature
            self.topP = topP
            self.user = user
        }
    }
}

extension OpenAI.API.Completions.Request.Create.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case gpt35TurboInstruct
        case davinci002
        case babbage002
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "gpt-3.5-turbo-instruct": .gpt35TurboInstruct
                case "davinci-002": .davinci002
                case "babbage-002": .babbage002
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .gpt35TurboInstruct: "gpt-3.5-turbo-instruct"
            case .davinci002: "davinci-002"
            case .babbage002: "babbage-002"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Completions.Request.Create {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.API.Completions.Request.Create.Model.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString && [.string("gpt-3.5-turbo-instruct"), .string("davinci-002"), .string("babbage-002")].contains(json) {
                        return .choice(try OpenAI.API.Completions.Request.Create.Model.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.API.Completions.Request.Create.Model.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Completions.Request.Create {
    public enum Prompt: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        indirect case listValue([Int64])
        indirect case listValueValue([[Int64]])
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isArray {
                        do throws(JSON.Error) { return .list(try JSON.Array(String.coder).parse(json: json)) } catch {}
                    }
                    if json.isArray {
                        do throws(JSON.Error) { return .listValue(try JSON.Array(Int64.coder).parse(json: json)) } catch {}
                    }
                    if json.isArray { return .listValueValue(try JSON.Array(JSON.Array(Int64.coder)).parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .list(let value): try JSON.Array(String.coder).json(value)
                    case .listValue(let value): try JSON.Array(Int64.coder).json(value)
                    case .listValueValue(let value): try JSON.Array(JSON.Array(Int64.coder)).json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Completions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamOptions: Hashable, Sendable, JSON.Coded {
        public var includeUsage: Bool?
        public var includeObfuscation: Bool?

        public init(includeUsage: Bool? = nil, includeObfuscation: Bool? = nil) {
            self.includeUsage = includeUsage
            self.includeObfuscation = includeObfuscation
        }
    }
}
