public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAIContracts3.Realtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts3.Realtime.Sessions.Request.Create) async throws(OpenAI.Failure) -> OpenAI.RealtimeSessionCreateResponse
        }
    }
}

extension OpenAIContracts3.Realtime.Sessions: HTTP.Interface {}

extension OpenAIContracts3.Realtime.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/sessions"
        HTTP.Body.json(OpenAIContracts3.Realtime.Sessions.Request.Create.self)
    }
}

extension OpenAIContracts3.Realtime.Sessions {
    public enum Request {}
}

extension OpenAIContracts3.Realtime.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientSecret: OpenAIContracts3.Realtime.Sessions.Request.Create.ClientSecret
        public var modalities: [OpenAIContracts3.Realtime.Sessions.Request.Create.Modalities]?
        public var instructions: String?
        public var voice: OpenAI.VoiceIdsOrCustomVoice?
        public var inputAudioFormat: String?
        public var outputAudioFormat: String?
        public var inputAudioTranscription: OpenAIContracts3.Realtime.Sessions.Request.Create.InputAudioTranscription?
        public var speed: Double?
        public var tracing: OpenAIContracts3.Realtime.Sessions.Request.Create.Tracing?
        public var turnDetection: OpenAIContracts3.Realtime.Sessions.Request.Create.TurnDetection?
        public var tools: [OpenAIContracts3.Realtime.Sessions.Request.Create.Tools]?
        public var toolChoice: String?
        public var temperature: Double?
        public var maxResponseOutputTokens: OpenAIContracts3.Realtime.Sessions.Request.Create.MaxResponseOutputTokens?
        public var truncation: OpenAI.RealtimeTruncation?
        public var prompt: OpenAIContracts3.Realtime.Sessions.Request.Create.Prompt?

        public init(
            clientSecret: OpenAIContracts3.Realtime.Sessions.Request.Create.ClientSecret,
            modalities: [OpenAIContracts3.Realtime.Sessions.Request.Create.Modalities]? = nil,
            instructions: String? = nil,
            voice: OpenAI.VoiceIdsOrCustomVoice? = nil,
            inputAudioFormat: String? = nil,
            outputAudioFormat: String? = nil,
            inputAudioTranscription: OpenAIContracts3.Realtime.Sessions.Request.Create.InputAudioTranscription? = nil,
            speed: Double? = nil,
            tracing: OpenAIContracts3.Realtime.Sessions.Request.Create.Tracing? = nil,
            turnDetection: OpenAIContracts3.Realtime.Sessions.Request.Create.TurnDetection? = nil,
            tools: [OpenAIContracts3.Realtime.Sessions.Request.Create.Tools]? = nil,
            toolChoice: String? = nil,
            temperature: Double? = nil,
            maxResponseOutputTokens: OpenAIContracts3.Realtime.Sessions.Request.Create.MaxResponseOutputTokens? = nil,
            truncation: OpenAI.RealtimeTruncation? = nil,
            prompt: OpenAIContracts3.Realtime.Sessions.Request.Create.Prompt? = nil
        ) {
            self.clientSecret = clientSecret
            self.modalities = modalities
            self.instructions = instructions
            self.voice = voice
            self.inputAudioFormat = inputAudioFormat
            self.outputAudioFormat = outputAudioFormat
            self.inputAudioTranscription = inputAudioTranscription
            self.speed = speed
            self.tracing = tracing
            self.turnDetection = turnDetection
            self.tools = tools
            self.toolChoice = toolChoice
            self.temperature = temperature
            self.maxResponseOutputTokens = maxResponseOutputTokens
            self.truncation = truncation
            self.prompt = prompt
        }
    }
}

extension OpenAIContracts3.Realtime.Sessions.Request.Create.Modalities {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "audio": .audio
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .audio: "audio"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Realtime.Sessions.Request.Create.Tracing {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isObject { return .tracingConfiguration(try OpenAIContracts3.Realtime.Sessions.Request.Create.Tracing.TracingConfiguration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .tracingConfiguration(let value): try OpenAIContracts3.Realtime.Sessions.Request.Create.Tracing.TracingConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Realtime.Sessions.Request.Create.Tracing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TracingConfiguration: Hashable, Sendable, JSON.Coded {
        public var workflowName: String?
        public var groupId: String?
        public var metadata: JSON?

        public init(workflowName: String? = nil, groupId: String? = nil, metadata: JSON? = nil) {
            self.workflowName = workflowName
            self.groupId = groupId
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts3.Realtime.Sessions.Request.Create.MaxResponseOutputTokens {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isString && [.string("inf")].contains(json) { return .inf(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .integer(let value): try Int64.coder.json(value)
                case .inf(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Realtime.Sessions.Request.Create.Prompt.Variables {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("input_text") { return .inputTextContent(try OpenAI.InputTextContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_image") { return .inputImageContent(try OpenAI.InputImageContent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("input_file") { return .inputFileContent(try OpenAI.InputFileContent.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .inputTextContent(let value): try OpenAI.InputTextContent.coder.json(value)
                case .inputImageContent(let value): try OpenAI.InputImageContent.coder.json(value)
                case .inputFileContent(let value): try OpenAI.InputFileContent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Realtime.Sessions.Request.Create.Prompt {
    public enum Variables: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case inputTextContent(OpenAI.InputTextContent)
        indirect case inputImageContent(OpenAI.InputImageContent)
        indirect case inputFileContent(OpenAI.InputFileContent)
        case other(JSON)
    }
}

extension OpenAIContracts3.Realtime.Sessions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSecret: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var expiresAt: Int64

        public init(value: String, expiresAt: Int64) {
            self.value = value
            self.expiresAt = expiresAt
        }
    }
}

extension OpenAIContracts3.Realtime.Sessions.Request.Create {
    public enum Modalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case audio
        case other(String)
    }
}

extension OpenAIContracts3.Realtime.Sessions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputAudioTranscription: Hashable, Sendable, JSON.Coded {
        public var model: String?

        public init(model: String? = nil) {
            self.model = model
        }
    }
}

extension OpenAIContracts3.Realtime.Sessions.Request.Create {
    public enum Tracing: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case tracingConfiguration(OpenAIContracts3.Realtime.Sessions.Request.Create.Tracing.TracingConfiguration)
        case other(JSON)
    }
}

extension OpenAIContracts3.Realtime.Sessions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TurnDetection: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var threshold: Double?
        public var prefixPaddingMs: Int64?
        public var silenceDurationMs: Int64?

        public init(type: String? = nil, threshold: Double? = nil, prefixPaddingMs: Int64? = nil, silenceDurationMs: Int64? = nil) {
            self.type = type
            self.threshold = threshold
            self.prefixPaddingMs = prefixPaddingMs
            self.silenceDurationMs = silenceDurationMs
        }
    }
}

extension OpenAIContracts3.Realtime.Sessions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tools: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var name: String?
        public var description: String?
        public var parameters: JSON?

        public init(type: String? = nil, name: String? = nil, description: String? = nil, parameters: JSON? = nil) {
            self.type = type
            self.name = name
            self.description = description
            self.parameters = parameters
        }
    }
}

extension OpenAIContracts3.Realtime.Sessions.Request.Create {
    public enum MaxResponseOutputTokens: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case inf(String)
        case other(JSON)
    }
}

extension OpenAIContracts3.Realtime.Sessions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prompt: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: String?
        public var variables: [String: OpenAIContracts3.Realtime.Sessions.Request.Create.Prompt.Variables]?

        public init(id: String, version: String? = nil, variables: [String: OpenAIContracts3.Realtime.Sessions.Request.Create.Prompt.Variables]? = nil) {
            self.id = id
            self.version = version
            self.variables = variables
        }
    }
}
