public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAIContracts3.Realtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calls: Calls.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts3.Realtime.Calls.Request.Create) async throws(OpenAI.Failure) -> HTTP.Reply.Message<OpenAIContracts3.Realtime.Calls.Reply.CreateHeaders, [Byte]>
            func accept(callId: String, _ request: OpenAIContracts3.Realtime.Calls.Request.Accept) async throws(OpenAI.Failure)
            func hangup(callId: String) async throws(OpenAI.Failure)
            func refer(callId: String, _ request: OpenAIContracts3.Realtime.Calls.Request.Refer) async throws(OpenAI.Failure)
            func reject(callId: String, _ request: OpenAIContracts3.Realtime.Calls.Request.Reject) async throws(OpenAI.Failure)
        }
    }
}

extension OpenAIContracts3.Realtime.Calls: HTTP.Interface {}

extension OpenAIContracts3.Realtime.Calls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/calls"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/sdp"))
        HTTP.Body.multipart(OpenAIContracts3.Realtime.Calls.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OpenAIContracts3.Realtime.Calls.Reply.CreateHeaders>, HTTP.Reply.Octets>, OpenAI.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OpenAIContracts3.Realtime.Calls.Reply.CreateHeaders.self), HTTP.Reply.Octets(type: "application", subtype: "sdp")), or: OpenAI.Failure.refusal)
    }
}

extension OpenAIContracts3.Realtime.Calls.Accept: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/calls"
        \.callId
        "accept"
        HTTP.Body.json(OpenAIContracts3.Realtime.Calls.Request.Accept.self)
    }
}

extension OpenAIContracts3.Realtime.Calls.Hangup: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/calls"
        \.callId
        "hangup"
    }
}

extension OpenAIContracts3.Realtime.Calls.Refer: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/calls"
        \.callId
        "refer"
        HTTP.Body.json(OpenAIContracts3.Realtime.Calls.Request.Refer.self)
    }
}

extension OpenAIContracts3.Realtime.Calls.Reject: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/calls"
        \.callId
        "reject"
        HTTP.Body.json(OpenAIContracts3.Realtime.Calls.Request.Reject.self)
    }
}

extension OpenAIContracts3.Realtime.Calls {
    public enum Request {}
}

extension OpenAIContracts3.Realtime.Calls.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var sdp: String
        public var session: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session?

        public init(sdp: String, session: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session? = nil) {
            self.sdp = sdp
            self.session = session
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Accept: Hashable, Sendable, JSON.Coded {
        public let type: OpenAIContracts3.Realtime.Calls.Request.Accept.TypeValue
        public var outputModalities: [OpenAIContracts3.Realtime.Calls.Request.Accept.OutputModalities]?
        public var model: OpenAIContracts3.Realtime.Calls.Request.Accept.Model?
        public var instructions: String?
        public var audio: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio?
        public var include: [String]?
        public var tracing: OpenAIContracts3.Realtime.Calls.Request.Accept.Tracing?
        public var tools: [OpenAIContracts3.Realtime.Calls.Request.Accept.Tools]?
        public var toolChoice: OpenAIContracts3.Realtime.Calls.Request.Accept.ToolChoice?
        public var parallelToolCalls: Bool?
        public var reasoning: OpenAI.RealtimeReasoning?
        public var maxOutputTokens: OpenAIContracts3.Realtime.Calls.Request.Accept.MaxOutputTokens?
        public var truncation: OpenAI.RealtimeTruncation?
        public var prompt: OpenAIContracts3.Realtime.Calls.Request.Accept.Prompt?

        public init(
            outputModalities: [OpenAIContracts3.Realtime.Calls.Request.Accept.OutputModalities]? = nil,
            model: OpenAIContracts3.Realtime.Calls.Request.Accept.Model? = nil,
            instructions: String? = nil,
            audio: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio? = nil,
            include: [String]? = nil,
            tracing: OpenAIContracts3.Realtime.Calls.Request.Accept.Tracing? = nil,
            tools: [OpenAIContracts3.Realtime.Calls.Request.Accept.Tools]? = nil,
            toolChoice: OpenAIContracts3.Realtime.Calls.Request.Accept.ToolChoice? = nil,
            parallelToolCalls: Bool? = nil,
            reasoning: OpenAI.RealtimeReasoning? = nil,
            maxOutputTokens: OpenAIContracts3.Realtime.Calls.Request.Accept.MaxOutputTokens? = nil,
            truncation: OpenAI.RealtimeTruncation? = nil,
            prompt: OpenAIContracts3.Realtime.Calls.Request.Accept.Prompt? = nil
        ) {
            self.outputModalities = outputModalities
            self.model = model
            self.instructions = instructions
            self.audio = audio
            self.include = include
            self.tracing = tracing
            self.tools = tools
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.reasoning = reasoning
            self.maxOutputTokens = maxOutputTokens
            self.truncation = truncation
            self.prompt = prompt
            self.type = .realtime
        }

        private init(
            type: OpenAIContracts3.Realtime.Calls.Request.Accept.TypeValue,
            outputModalities: [OpenAIContracts3.Realtime.Calls.Request.Accept.OutputModalities]?,
            model: OpenAIContracts3.Realtime.Calls.Request.Accept.Model?,
            instructions: String?,
            audio: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio?,
            include: [String]?,
            tracing: OpenAIContracts3.Realtime.Calls.Request.Accept.Tracing?,
            tools: [OpenAIContracts3.Realtime.Calls.Request.Accept.Tools]?,
            toolChoice: OpenAIContracts3.Realtime.Calls.Request.Accept.ToolChoice?,
            parallelToolCalls: Bool?,
            reasoning: OpenAI.RealtimeReasoning?,
            maxOutputTokens: OpenAIContracts3.Realtime.Calls.Request.Accept.MaxOutputTokens?,
            truncation: OpenAI.RealtimeTruncation?,
            prompt: OpenAIContracts3.Realtime.Calls.Request.Accept.Prompt?
        ) {
            self.type = type
            self.outputModalities = outputModalities
            self.model = model
            self.instructions = instructions
            self.audio = audio
            self.include = include
            self.tracing = tracing
            self.tools = tools
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.reasoning = reasoning
            self.maxOutputTokens = maxOutputTokens
            self.truncation = truncation
            self.prompt = prompt
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refer: Hashable, Sendable, JSON.Coded {
        public var targetUri: String

        public init(targetUri: String) {
            self.targetUri = targetUri
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reject: Hashable, Sendable, JSON.Coded {
        public var statusCode: Int64?

        public init(statusCode: Int64? = nil) {
            self.statusCode = statusCode
        }
    }
}

extension OpenAIContracts3.Realtime.Calls {
    public enum Reply {}
}

extension OpenAIContracts3.Realtime.Calls.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.TypeValue {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.OutputModalities {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.NoiseReduction.TypeValue {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.NoiseReduction {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case nearField = "near_field"
        case farField = "far_field"
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.ServerVad.TypeValue {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.ServerVad {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case serverVad = "server_vad"
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.SemanticVad.TypeValue {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.SemanticVad.Eagerness {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.SemanticVad {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case semanticVad = "semantic_vad"
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.SemanticVad {
    public enum Eagerness: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case low
        case medium
        case high
        case auto
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection {
    public static var fields: OpenAI.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenAI.read(OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.ServerVad.fields, node) { return .serverVad(value) }
                if let value = OpenAI.read(OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.SemanticVad.fields, node) { return .semanticVad(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .serverVad(let value): try OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.ServerVad.fields.serialize(value, into: &node)
                case .semanticVad(let value): try OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.SemanticVad.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection {
    @Form(keys: .snake, arrays: .repeated)
    public struct ServerVad: Hashable, Sendable, Form.Coded {
        public let type: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.ServerVad.TypeValue
        public var threshold: Double?
        public var prefixPaddingMs: Int64?
        public var silenceDurationMs: Int64?
        public var createResponse: Bool?
        public var interruptResponse: Bool?
        public var idleTimeoutMs: Int64?

        public init(
            threshold: Double? = nil,
            prefixPaddingMs: Int64? = nil,
            silenceDurationMs: Int64? = nil,
            createResponse: Bool? = nil,
            interruptResponse: Bool? = nil,
            idleTimeoutMs: Int64? = nil
        ) {
            self.threshold = threshold
            self.prefixPaddingMs = prefixPaddingMs
            self.silenceDurationMs = silenceDurationMs
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
            self.idleTimeoutMs = idleTimeoutMs
            self.type = .serverVad
        }

        private init(
            type: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.ServerVad.TypeValue,
            threshold: Double?,
            prefixPaddingMs: Int64?,
            silenceDurationMs: Int64?,
            createResponse: Bool?,
            interruptResponse: Bool?,
            idleTimeoutMs: Int64?
        ) {
            self.type = type
            self.threshold = threshold
            self.prefixPaddingMs = prefixPaddingMs
            self.silenceDurationMs = silenceDurationMs
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
            self.idleTimeoutMs = idleTimeoutMs
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection {
    @Form(keys: .snake, arrays: .repeated)
    public struct SemanticVad: Hashable, Sendable, Form.Coded {
        public let type: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.SemanticVad.TypeValue
        public var eagerness: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.SemanticVad.Eagerness?
        public var createResponse: Bool?
        public var interruptResponse: Bool?

        public init(
            eagerness: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.SemanticVad.Eagerness? = nil,
            createResponse: Bool? = nil,
            interruptResponse: Bool? = nil
        ) {
            self.eagerness = eagerness
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
            self.type = .semanticVad
        }

        private init(
            type: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.SemanticVad.TypeValue,
            eagerness: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.SemanticVad.Eagerness?,
            createResponse: Bool?,
            interruptResponse: Bool?
        ) {
            self.type = type
            self.eagerness = eagerness
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input {
    @Form(keys: .snake, arrays: .repeated)
    public struct NoiseReduction: Hashable, Sendable, Form.Coded {
        public var type: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.NoiseReduction.TypeValue?
        public var strength: Double?

        public init(type: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.NoiseReduction.TypeValue? = nil, strength: Double? = nil) {
            self.type = type
            self.strength = strength
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input {
    public indirect enum TurnDetection: Hashable, Sendable, Form.Coded {
        case serverVad(OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.ServerVad)
        case semanticVad(OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.SemanticVad)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio {
    @Form(keys: .snake, arrays: .repeated)
    public struct Input: Hashable, Sendable, Form.Coded {
        public var format: OpenAI.RealtimeAudioFormatsForm?
        public var transcription: OpenAI.AudioTranscriptionForm?
        public var noiseReduction: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.NoiseReduction?
        public var turnDetection: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection?

        public init(
            format: OpenAI.RealtimeAudioFormatsForm? = nil,
            transcription: OpenAI.AudioTranscriptionForm? = nil,
            noiseReduction: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.NoiseReduction? = nil,
            turnDetection: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection? = nil
        ) {
            self.format = format
            self.transcription = transcription
            self.noiseReduction = noiseReduction
            self.turnDetection = turnDetection
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio {
    @Form(keys: .snake, arrays: .repeated)
    public struct Output: Hashable, Sendable, Form.Coded {
        public var format: OpenAI.RealtimeAudioFormatsForm?
        public var voice: OpenAI.VoiceIdsOrCustomVoiceForm?
        public var speed: Double?

        public init(format: OpenAI.RealtimeAudioFormatsForm? = nil, voice: OpenAI.VoiceIdsOrCustomVoiceForm? = nil, speed: Double? = nil) {
            self.format = format
            self.voice = voice
            self.speed = speed
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Tracing {
    public static var fields: OpenAI.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenAI.read(String.fields, node) { return .auto(value) }
                if let value = OpenAI.read(OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Tracing.TracingConfiguration.fields, node) { return .tracingConfiguration(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .auto(let value): try String.fields.serialize(value, into: &node)
                case .tracingConfiguration(let value): try OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Tracing.TracingConfiguration.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Tracing {
    @Form(keys: .snake, arrays: .repeated)
    public struct TracingConfiguration: Hashable, Sendable, Form.Coded {
        public var workflowName: String?
        public var groupId: String?
        public var metadata: [String: String]?

        public init(workflowName: String? = nil, groupId: String? = nil, metadata: [String: String]? = nil) {
            self.workflowName = workflowName
            self.groupId = groupId
            self.metadata = metadata
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Tools {
    public static var fields: OpenAI.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenAI.read(OpenAI.RealtimeFunctionToolForm.fields, node) { return .realtimeFunctionTool(value) }
                if let value = OpenAI.read(OpenAI.MCPToolForm.fields, node) { return .mcpTool(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .realtimeFunctionTool(let value): try OpenAI.RealtimeFunctionToolForm.fields.serialize(value, into: &node)
                case .mcpTool(let value): try OpenAI.MCPToolForm.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.ToolChoice.Choice {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.ToolChoice {
    public static var fields: OpenAI.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenAI.read(OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.ToolChoice.Choice.fields, node) { return .choice(value) }
                if let value = OpenAI.read(OpenAI.ToolChoiceFunctionForm.fields, node) { return .toolChoiceFunction(value) }
                if let value = OpenAI.read(OpenAI.ToolChoiceMCPForm.fields, node) { return .toolChoiceMcp(value) }
                throw .shape(path: [], expected: "one of 3 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .choice(let value): try OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.ToolChoice.Choice.fields.serialize(value, into: &node)
                case .toolChoiceFunction(let value): try OpenAI.ToolChoiceFunctionForm.fields.serialize(value, into: &node)
                case .toolChoiceMcp(let value): try OpenAI.ToolChoiceMCPForm.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.ToolChoice {
    public enum Choice: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case none
        case auto
        case required
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.MaxOutputTokens {
    public static var fields: OpenAI.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenAI.read(Int64.fields, node) { return .integer(value) }
                if let value = OpenAI.read(String.fields, node) { return .inf(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .integer(let value): try Int64.fields.serialize(value, into: &node)
                case .inf(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables {
    public static var fields: OpenAI.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenAI.read(String.fields, node) { return .text(value) }
                if let value = OpenAI.read(OpenAI.InputTextContentForm.fields, node) { return .inputTextContent(value) }
                if let value = OpenAI.read(OpenAI.InputImageContentForm.fields, node) { return .inputImageContent(value) }
                if let value = OpenAI.read(OpenAI.InputFileContentForm.fields, node) { return .inputFileContent(value) }
                throw .shape(path: [], expected: "one of 4 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .inputTextContent(let value): try OpenAI.InputTextContentForm.fields.serialize(value, into: &node)
                case .inputImageContent(let value): try OpenAI.InputImageContentForm.fields.serialize(value, into: &node)
                case .inputFileContent(let value): try OpenAI.InputFileContentForm.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Prompt {
    public indirect enum Variables: Hashable, Sendable, Form.Coded {
        case text(String)
        case inputTextContent(OpenAI.InputTextContentForm)
        case inputImageContent(OpenAI.InputImageContentForm)
        case inputFileContent(OpenAI.InputFileContentForm)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case realtime
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session {
    public enum OutputModalities: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case text
        case audio
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session {
    @Form(keys: .snake, arrays: .repeated)
    public struct Audio: Hashable, Sendable, Form.Coded {
        public var input: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input?
        public var output: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Output?

        public init(
            input: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Input? = nil,
            output: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio.Output? = nil
        ) {
            self.input = input
            self.output = output
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session {
    public indirect enum Tracing: Hashable, Sendable, Form.Coded {
        case auto(String)
        case tracingConfiguration(OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Tracing.TracingConfiguration)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session {
    public indirect enum Tools: Hashable, Sendable, Form.Coded {
        case realtimeFunctionTool(OpenAI.RealtimeFunctionToolForm)
        case mcpTool(OpenAI.MCPToolForm)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session {
    public indirect enum ToolChoice: Hashable, Sendable, Form.Coded {
        case choice(OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.ToolChoice.Choice)
        case toolChoiceFunction(OpenAI.ToolChoiceFunctionForm)
        case toolChoiceMcp(OpenAI.ToolChoiceMCPForm)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session {
    public indirect enum MaxOutputTokens: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case inf(String)
        case other(String)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session {
    @Form(keys: .snake, arrays: .repeated)
    public struct Prompt: Hashable, Sendable, Form.Coded {
        public var id: String
        public var version: String?
        public var variables: [String: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables]?

        public init(id: String, version: String? = nil, variables: [String: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables]? = nil) {
            self.id = id
            self.version = version
            self.variables = variables
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create.Values {
    @Form(keys: .snake, arrays: .repeated)
    public struct Session: Hashable, Sendable, Form.Coded {
        public let type: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.TypeValue
        public var outputModalities: [OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.OutputModalities]?
        public var model: String?
        public var instructions: String?
        public var audio: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio?
        public var include: [String]?
        public var tracing: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Tracing?
        public var tools: [OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Tools]?
        public var toolChoice: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.ToolChoice?
        public var parallelToolCalls: Bool?
        public var reasoning: OpenAI.RealtimeReasoningForm?
        public var maxOutputTokens: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.MaxOutputTokens?
        public var truncation: OpenAI.RealtimeTruncationForm?
        public var prompt: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Prompt?

        public init(
            outputModalities: [OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.OutputModalities]? = nil,
            model: String? = nil,
            instructions: String? = nil,
            audio: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio? = nil,
            include: [String]? = nil,
            tracing: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Tracing? = nil,
            tools: [OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Tools]? = nil,
            toolChoice: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.ToolChoice? = nil,
            parallelToolCalls: Bool? = nil,
            reasoning: OpenAI.RealtimeReasoningForm? = nil,
            maxOutputTokens: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.MaxOutputTokens? = nil,
            truncation: OpenAI.RealtimeTruncationForm? = nil,
            prompt: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Prompt? = nil
        ) {
            self.outputModalities = outputModalities
            self.model = model
            self.instructions = instructions
            self.audio = audio
            self.include = include
            self.tracing = tracing
            self.tools = tools
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.reasoning = reasoning
            self.maxOutputTokens = maxOutputTokens
            self.truncation = truncation
            self.prompt = prompt
            self.type = .realtime
        }

        private init(
            type: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.TypeValue,
            outputModalities: [OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.OutputModalities]?,
            model: String?,
            instructions: String?,
            audio: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Audio?,
            include: [String]?,
            tracing: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Tracing?,
            tools: [OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Tools]?,
            toolChoice: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.ToolChoice?,
            parallelToolCalls: Bool?,
            reasoning: OpenAI.RealtimeReasoningForm?,
            maxOutputTokens: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.MaxOutputTokens?,
            truncation: OpenAI.RealtimeTruncationForm?,
            prompt: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session.Prompt?
        ) {
            self.type = type
            self.outputModalities = outputModalities
            self.model = model
            self.instructions = instructions
            self.audio = audio
            self.include = include
            self.tracing = tracing
            self.tools = tools
            self.toolChoice = toolChoice
            self.parallelToolCalls = parallelToolCalls
            self.reasoning = reasoning
            self.maxOutputTokens = maxOutputTokens
            self.truncation = truncation
            self.prompt = prompt
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(sdp: values.sdp, session: values.session)
    }

    public var values: Values { .init(sdp: sdp, session: session) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        [:]
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var sdp: String
        public var session: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session?

        public init(sdp: String, session: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session? = nil) {
            self.sdp = sdp
            self.session = session
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Reply.CreateHeaders {
    public static var names: [String] { ["Location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenAIContracts3.Realtime.Calls.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Location")
        public var location: String?

        public init(location: String? = nil) {
            self.location = location
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.TypeValue {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.OutputModalities {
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

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Model.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gpt-realtime": .gptRealtime
            case "gpt-realtime-1.5": .gptRealtimeminusOne5
            case "gpt-realtime-2": .gptRealtime2
            case "gpt-realtime-2.1": .gptRealtime21
            case "gpt-realtime-2.1-mini": .gptRealtime21Mini
            case "gpt-realtime-2025-08-28": .gptRealtime20250828
            case "gpt-4o-realtime-preview": .gpt4ORealtimePreview
            case "gpt-4o-realtime-preview-2024-10-01": .gpt4ORealtimePreview2024MinusOne001
            case "gpt-4o-realtime-preview-2024-12-17": .gpt4ORealtimePreview2024MinusOne2minusOne7
            case "gpt-4o-realtime-preview-2025-06-03": .gpt4ORealtimePreview20250603
            case "gpt-4o-mini-realtime-preview": .gpt4OMiniRealtimePreview
            case "gpt-4o-mini-realtime-preview-2024-12-17": .gpt4OMiniRealtimePreview2024MinusOne2minusOne7
            case "gpt-realtime-mini": .gptRealtimeMini
            case "gpt-realtime-mini-2025-10-06": .gptRealtimeMini2025MinusOne006
            case "gpt-realtime-mini-2025-12-15": .gptRealtimeMini2025MinusOne2minusOne5
            case "gpt-audio-1.5": .gptAudiominusOne5
            case "gpt-audio-mini": .gptAudioMini
            case "gpt-audio-mini-2025-10-06": .gptAudioMini2025MinusOne006
            case "gpt-audio-mini-2025-12-15": .gptAudioMini2025MinusOne2minusOne5
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gptRealtime: "gpt-realtime"
        case .gptRealtimeminusOne5: "gpt-realtime-1.5"
        case .gptRealtime2: "gpt-realtime-2"
        case .gptRealtime21: "gpt-realtime-2.1"
        case .gptRealtime21Mini: "gpt-realtime-2.1-mini"
        case .gptRealtime20250828: "gpt-realtime-2025-08-28"
        case .gpt4ORealtimePreview: "gpt-4o-realtime-preview"
        case .gpt4ORealtimePreview2024MinusOne001: "gpt-4o-realtime-preview-2024-10-01"
        case .gpt4ORealtimePreview2024MinusOne2minusOne7: "gpt-4o-realtime-preview-2024-12-17"
        case .gpt4ORealtimePreview20250603: "gpt-4o-realtime-preview-2025-06-03"
        case .gpt4OMiniRealtimePreview: "gpt-4o-mini-realtime-preview"
        case .gpt4OMiniRealtimePreview2024MinusOne2minusOne7: "gpt-4o-mini-realtime-preview-2024-12-17"
        case .gptRealtimeMini: "gpt-realtime-mini"
        case .gptRealtimeMini2025MinusOne006: "gpt-realtime-mini-2025-10-06"
        case .gptRealtimeMini2025MinusOne2minusOne5: "gpt-realtime-mini-2025-12-15"
        case .gptAudiominusOne5: "gpt-audio-1.5"
        case .gptAudioMini: "gpt-audio-mini"
        case .gptAudioMini2025MinusOne006: "gpt-audio-mini-2025-10-06"
        case .gptAudioMini2025MinusOne2minusOne5: "gpt-audio-mini-2025-12-15"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Model {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("gpt-realtime"),
                        .string("gpt-realtime-1.5"),
                        .string("gpt-realtime-2"),
                        .string("gpt-realtime-2.1"),
                        .string("gpt-realtime-2.1-mini"),
                        .string("gpt-realtime-2025-08-28"),
                        .string("gpt-4o-realtime-preview"),
                        .string("gpt-4o-realtime-preview-2024-10-01"),
                        .string("gpt-4o-realtime-preview-2024-12-17"),
                        .string("gpt-4o-realtime-preview-2025-06-03"),
                        .string("gpt-4o-mini-realtime-preview"),
                        .string("gpt-4o-mini-realtime-preview-2024-12-17"),
                        .string("gpt-realtime-mini"),
                        .string("gpt-realtime-mini-2025-10-06"),
                        .string("gpt-realtime-mini-2025-12-15"),
                        .string("gpt-audio-1.5"),
                        .string("gpt-audio-mini"),
                        .string("gpt-audio-mini-2025-10-06"),
                        .string("gpt-audio-mini-2025-12-15"),
                    ].contains(json)
                {
                    return .choice(try OpenAIContracts3.Realtime.Calls.Request.Accept.Model.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAIContracts3.Realtime.Calls.Request.Accept.Model.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gptRealtime
        case gptRealtimeminusOne5
        case gptRealtime2
        case gptRealtime21
        case gptRealtime21Mini
        case gptRealtime20250828
        case gpt4ORealtimePreview
        case gpt4ORealtimePreview2024MinusOne001
        case gpt4ORealtimePreview2024MinusOne2minusOne7
        case gpt4ORealtimePreview20250603
        case gpt4OMiniRealtimePreview
        case gpt4OMiniRealtimePreview2024MinusOne2minusOne7
        case gptRealtimeMini
        case gptRealtimeMini2025MinusOne006
        case gptRealtimeMini2025MinusOne2minusOne5
        case gptAudiominusOne5
        case gptAudioMini
        case gptAudioMini2025MinusOne006
        case gptAudioMini2025MinusOne2minusOne5
        case other(String)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.NoiseReduction.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "near_field": .nearField
            case "far_field": .farField
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .nearField: "near_field"
        case .farField: "far_field"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.NoiseReduction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nearField
        case farField
        case other(String)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.ServerVad.TypeValue {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.ServerVad {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serverVad = "server_vad"
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.SemanticVad.TypeValue {
    public var description: String { rawValue }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.SemanticVad.Eagerness {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.SemanticVad {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case semanticVad = "semantic_vad"
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.SemanticVad {
    public enum Eagerness: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case auto
        case other(String)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("server_vad") {
                    return .serverVad(try OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.ServerVad.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("semantic_vad") {
                    return .semanticVad(try OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.SemanticVad.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .serverVad(let value): try OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.ServerVad.coder.json(value)
                case .semanticVad(let value): try OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.SemanticVad.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerVad: Hashable, Sendable, JSON.Coded {
        public let type: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.ServerVad.TypeValue
        public var threshold: Double?
        public var prefixPaddingMs: Int64?
        public var silenceDurationMs: Int64?
        public var createResponse: Bool?
        public var interruptResponse: Bool?
        public var idleTimeoutMs: Int64?

        public init(
            threshold: Double? = nil,
            prefixPaddingMs: Int64? = nil,
            silenceDurationMs: Int64? = nil,
            createResponse: Bool? = nil,
            interruptResponse: Bool? = nil,
            idleTimeoutMs: Int64? = nil
        ) {
            self.threshold = threshold
            self.prefixPaddingMs = prefixPaddingMs
            self.silenceDurationMs = silenceDurationMs
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
            self.idleTimeoutMs = idleTimeoutMs
            self.type = .serverVad
        }

        private init(
            type: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.ServerVad.TypeValue,
            threshold: Double?,
            prefixPaddingMs: Int64?,
            silenceDurationMs: Int64?,
            createResponse: Bool?,
            interruptResponse: Bool?,
            idleTimeoutMs: Int64?
        ) {
            self.type = type
            self.threshold = threshold
            self.prefixPaddingMs = prefixPaddingMs
            self.silenceDurationMs = silenceDurationMs
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
            self.idleTimeoutMs = idleTimeoutMs
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SemanticVad: Hashable, Sendable, JSON.Coded {
        public let type: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.SemanticVad.TypeValue
        public var eagerness: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.SemanticVad.Eagerness?
        public var createResponse: Bool?
        public var interruptResponse: Bool?

        public init(eagerness: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.SemanticVad.Eagerness? = nil, createResponse: Bool? = nil, interruptResponse: Bool? = nil) {
            self.eagerness = eagerness
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
            self.type = .semanticVad
        }

        private init(
            type: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.SemanticVad.TypeValue,
            eagerness: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.SemanticVad.Eagerness?,
            createResponse: Bool?,
            interruptResponse: Bool?
        ) {
            self.type = type
            self.eagerness = eagerness
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoiseReduction: Hashable, Sendable, JSON.Coded {
        public var type: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.NoiseReduction.TypeValue?
        public var strength: Double?

        public init(type: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.NoiseReduction.TypeValue? = nil, strength: Double? = nil) {
            self.type = type
            self.strength = strength
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input {
    public enum TurnDetection: Hashable, Sendable, JSON.Coded {
        indirect case serverVad(OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.ServerVad)
        indirect case semanticVad(OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.SemanticVad)
        case other(JSON)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.RealtimeAudioFormats?
        public var transcription: OpenAI.AudioTranscription?
        public var noiseReduction: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.NoiseReduction?
        public var turnDetection: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection?

        public init(
            format: OpenAI.RealtimeAudioFormats? = nil,
            transcription: OpenAI.AudioTranscription? = nil,
            noiseReduction: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.NoiseReduction? = nil,
            turnDetection: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection? = nil
        ) {
            self.format = format
            self.transcription = transcription
            self.noiseReduction = noiseReduction
            self.turnDetection = turnDetection
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.RealtimeAudioFormats?
        public var voice: OpenAI.VoiceIdsOrCustomVoice?
        public var speed: Double?

        public init(format: OpenAI.RealtimeAudioFormats? = nil, voice: OpenAI.VoiceIdsOrCustomVoice? = nil, speed: Double? = nil) {
            self.format = format
            self.voice = voice
            self.speed = speed
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Tracing {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isObject { return .tracingConfiguration(try OpenAIContracts3.Realtime.Calls.Request.Accept.Tracing.TracingConfiguration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .tracingConfiguration(let value): try OpenAIContracts3.Realtime.Calls.Request.Accept.Tracing.TracingConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Tracing {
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

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Tools {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("mcp") { return .mcpTool(try OpenAI.MCPTool.coder.parse(json: json)) }
                if json.isObject { return .realtimeFunctionTool(try OpenAI.RealtimeFunctionTool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .realtimeFunctionTool(let value): try OpenAI.RealtimeFunctionTool.coder.json(value)
                case .mcpTool(let value): try OpenAI.MCPTool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.ToolChoice.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "auto": .auto
            case "required": .required
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .auto: "auto"
        case .required: "required"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.ToolChoice {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .toolChoiceFunction(try OpenAI.ToolChoiceFunction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp") { return .toolChoiceMcp(try OpenAI.ToolChoiceMCP.coder.parse(json: json)) }
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                    return .choice(try OpenAIContracts3.Realtime.Calls.Request.Accept.ToolChoice.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenAIContracts3.Realtime.Calls.Request.Accept.ToolChoice.Choice.coder.json(value)
                case .toolChoiceFunction(let value): try OpenAI.ToolChoiceFunction.coder.json(value)
                case .toolChoiceMcp(let value): try OpenAI.ToolChoiceMCP.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.ToolChoice {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept.MaxOutputTokens {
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

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Prompt.Variables {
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

extension OpenAIContracts3.Realtime.Calls.Request.Accept.Prompt {
    public enum Variables: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case inputTextContent(OpenAI.InputTextContent)
        indirect case inputImageContent(OpenAI.InputImageContent)
        indirect case inputFileContent(OpenAI.InputFileContent)
        case other(JSON)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case realtime
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept {
    public enum OutputModalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case audio
        case other(String)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAIContracts3.Realtime.Calls.Request.Accept.Model.Choice)
        case other(JSON)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var input: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input?
        public var output: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Output?

        public init(input: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Input? = nil, output: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio.Output? = nil) {
            self.input = input
            self.output = output
        }
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept {
    public enum Tracing: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case tracingConfiguration(OpenAIContracts3.Realtime.Calls.Request.Accept.Tracing.TracingConfiguration)
        case other(JSON)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case realtimeFunctionTool(OpenAI.RealtimeFunctionTool)
        indirect case mcpTool(OpenAI.MCPTool)
        case other(JSON)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenAIContracts3.Realtime.Calls.Request.Accept.ToolChoice.Choice)
        indirect case toolChoiceFunction(OpenAI.ToolChoiceFunction)
        indirect case toolChoiceMcp(OpenAI.ToolChoiceMCP)
        case other(JSON)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept {
    public enum MaxOutputTokens: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case inf(String)
        case other(JSON)
    }
}

extension OpenAIContracts3.Realtime.Calls.Request.Accept {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prompt: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: String?
        public var variables: [String: OpenAIContracts3.Realtime.Calls.Request.Accept.Prompt.Variables]?

        public init(id: String, version: String? = nil, variables: [String: OpenAIContracts3.Realtime.Calls.Request.Accept.Prompt.Variables]? = nil) {
            self.id = id
            self.version = version
            self.variables = variables
        }
    }
}
