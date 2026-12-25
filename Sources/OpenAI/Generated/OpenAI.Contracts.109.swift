public import Byte
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Realtime {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calls: Calls.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.Realtime.Calls.Request.Create) async throws(OpenAI.Failure) -> [Byte]
            func accept(callId: String, _ request: OpenAI.API.Realtime.Calls.Request.Accept) async throws(OpenAI.Failure)
            func hangup(callId: String) async throws(OpenAI.Failure)
            func refer(callId: String, _ request: OpenAI.API.Realtime.Calls.Request.Refer) async throws(OpenAI.Failure)
            func reject(callId: String, _ request: OpenAI.API.Realtime.Calls.Request.Reject) async throws(OpenAI.Failure)
        }
    }
}

extension OpenAI.API.Realtime.Calls: HTTP.Interface {}

extension OpenAI.API.Realtime.Calls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/calls"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/sdp"))
        HTTP.Body.multipart(OpenAI.API.Realtime.Calls.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, OpenAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(type: "application", subtype: "sdp"), or: OpenAI.Failure.refusal)
    }
}

extension OpenAI.API.Realtime.Calls.Accept: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/calls"
        \.callId
        "accept"
        HTTP.Body.json(OpenAI.API.Realtime.Calls.Request.Accept.self)
    }
}

extension OpenAI.API.Realtime.Calls.Hangup: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/calls"
        \.callId
        "hangup"
    }
}

extension OpenAI.API.Realtime.Calls.Refer: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/calls"
        \.callId
        "refer"
        HTTP.Body.json(OpenAI.API.Realtime.Calls.Request.Refer.self)
    }
}

extension OpenAI.API.Realtime.Calls.Reject: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/realtime/calls"
        \.callId
        "reject"
        HTTP.Body.json(OpenAI.API.Realtime.Calls.Request.Reject.self)
    }
}

extension OpenAI.API.Realtime.Calls {
    public enum Request {}
}

extension OpenAI.API.Realtime.Calls.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var sdp: String
        public var session: OpenAI.API.Realtime.Calls.Request.Create.Values.Session?

        public init(sdp: String, session: OpenAI.API.Realtime.Calls.Request.Create.Values.Session? = nil) {
            self.sdp = sdp
            self.session = session
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            self.init(sdp: values.sdp, session: values.session)
        }

        public var values: Values { .init(sdp: sdp, session: session) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            let parts: [String: [HTTP.Body.Multipart.File]] = [:]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var sdp: String
            public var session: OpenAI.API.Realtime.Calls.Request.Create.Values.Session?

            public init(sdp: String, session: OpenAI.API.Realtime.Calls.Request.Create.Values.Session? = nil) {
                self.sdp = sdp
                self.session = session
            }
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Accept: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var outputModalities: [OpenAI.API.Realtime.Calls.Request.Accept.OutputModalities]?
        public var model: OpenAI.API.Realtime.Calls.Request.Accept.Model?
        public var instructions: String?
        public var audio: OpenAI.API.Realtime.Calls.Request.Accept.Audio?
        public var include: [String]?
        public var tracing: OpenAI.API.Realtime.Calls.Request.Accept.Tracing?
        public var tools: [OpenAI.API.Realtime.Calls.Request.Accept.Tools]?
        public var toolChoice: OpenAI.API.Realtime.Calls.Request.Accept.ToolChoice?
        public var parallelToolCalls: Bool?
        public var reasoning: OpenAI.RealtimeReasoning?
        public var maxOutputTokens: OpenAI.API.Realtime.Calls.Request.Accept.MaxOutputTokens?
        public var truncation: OpenAI.RealtimeTruncation?
        public var prompt: OpenAI.API.Realtime.Calls.Request.Accept.Prompt?

        public init(
            type: String,
            outputModalities: [OpenAI.API.Realtime.Calls.Request.Accept.OutputModalities]? = nil,
            model: OpenAI.API.Realtime.Calls.Request.Accept.Model? = nil,
            instructions: String? = nil,
            audio: OpenAI.API.Realtime.Calls.Request.Accept.Audio? = nil,
            include: [String]? = nil,
            tracing: OpenAI.API.Realtime.Calls.Request.Accept.Tracing? = nil,
            tools: [OpenAI.API.Realtime.Calls.Request.Accept.Tools]? = nil,
            toolChoice: OpenAI.API.Realtime.Calls.Request.Accept.ToolChoice? = nil,
            parallelToolCalls: Bool? = nil,
            reasoning: OpenAI.RealtimeReasoning? = nil,
            maxOutputTokens: OpenAI.API.Realtime.Calls.Request.Accept.MaxOutputTokens? = nil,
            truncation: OpenAI.RealtimeTruncation? = nil,
            prompt: OpenAI.API.Realtime.Calls.Request.Accept.Prompt? = nil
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

extension OpenAI.API.Realtime.Calls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refer: Hashable, Sendable, JSON.Coded {
        public var targetUri: String

        public init(targetUri: String) {
            self.targetUri = targetUri
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reject: Hashable, Sendable, JSON.Coded {
        public var statusCode: Int64?

        public init(statusCode: Int64? = nil) {
            self.statusCode = statusCode
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Format {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        public var type: String?
        public var rate: Int64?

        public init(type: String? = nil, rate: Int64? = nil) {
            self.type = type
            self.rate = rate
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Format {
    @Form(keys: .snake, arrays: .repeated)
    public struct ObjectValue: Hashable, Sendable, Form.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Format {
    @Form(keys: .snake, arrays: .repeated)
    public struct ObjectValueValue: Hashable, Sendable, Form.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Transcription {
    public enum Delay: String, Hashable, Sendable, Form.Coded {
        case minimal
        case low
        case medium
        case high
        case xhigh
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.NoiseReduction {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded {
        case nearField = "near_field"
        case farField = "far_field"
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.ObjectValue {
    public enum Eagerness: String, Hashable, Sendable, Form.Coded {
        case low
        case medium
        case high
        case auto
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        public var type: String
        public var threshold: Double?
        public var prefixPaddingMs: Int64?
        public var silenceDurationMs: Int64?
        public var createResponse: Bool?
        public var interruptResponse: Bool?
        public var idleTimeoutMs: Int64?

        public init(
            type: String,
            threshold: Double? = nil,
            prefixPaddingMs: Int64? = nil,
            silenceDurationMs: Int64? = nil,
            createResponse: Bool? = nil,
            interruptResponse: Bool? = nil,
            idleTimeoutMs: Int64? = nil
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

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection {
    @Form(keys: .snake, arrays: .repeated)
    public struct ObjectValue: Hashable, Sendable, Form.Coded {
        public var type: String
        public var eagerness: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.ObjectValue.Eagerness?
        public var createResponse: Bool?
        public var interruptResponse: Bool?

        public init(
            type: String,
            eagerness: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.ObjectValue.Eagerness? = nil,
            createResponse: Bool? = nil,
            interruptResponse: Bool? = nil
        ) {
            self.type = type
            self.eagerness = eagerness
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input {
    public indirect enum Format: Hashable, Sendable, Form.Coded {
        case object(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Format.Object)
        case objectValue(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Format.ObjectValue)
        case objectValueValue(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Format.ObjectValueValue)
        public static var fields: OpenAI.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Format.Object.fields, node) { return .object(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Format.ObjectValue.fields, node) { return .objectValue(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Format.ObjectValueValue.fields, node) { return .objectValueValue(value) }
                    throw .shape(path: [], expected: "one of 3 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .object(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Format.Object.fields.serialize(value, into: &node)
                    case .objectValue(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Format.ObjectValue.fields.serialize(value, into: &node)
                    case .objectValueValue(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Format.ObjectValueValue.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input {
    @Form(keys: .snake, arrays: .repeated)
    public struct Transcription: Hashable, Sendable, Form.Coded {
        public var model: String?
        public var language: String?
        public var languages: [String]?
        public var keywords: [String]?
        public var prompt: String?
        public var delay: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Transcription.Delay?

        public init(
            model: String? = nil,
            language: String? = nil,
            languages: [String]? = nil,
            keywords: [String]? = nil,
            prompt: String? = nil,
            delay: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Transcription.Delay? = nil
        ) {
            self.model = model
            self.language = language
            self.languages = languages
            self.keywords = keywords
            self.prompt = prompt
            self.delay = delay
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input {
    @Form(keys: .snake, arrays: .repeated)
    public struct NoiseReduction: Hashable, Sendable, Form.Coded {
        public var type: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.NoiseReduction.TypeValue?
        public var strength: Double?

        public init(type: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.NoiseReduction.TypeValue? = nil, strength: Double? = nil) {
            self.type = type
            self.strength = strength
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input {
    public indirect enum TurnDetection: Hashable, Sendable, Form.Coded {
        case object(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.Object)
        case objectValue(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.ObjectValue)
        public static var fields: OpenAI.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.Object.fields, node) { return .object(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.ObjectValue.fields, node) { return .objectValue(value) }
                    throw .shape(path: [], expected: "one of 2 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .object(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.Object.fields.serialize(value, into: &node)
                    case .objectValue(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection.ObjectValue.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Format {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        public var type: String?
        public var rate: Int64?

        public init(type: String? = nil, rate: Int64? = nil) {
            self.type = type
            self.rate = rate
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Format {
    @Form(keys: .snake, arrays: .repeated)
    public struct ObjectValue: Hashable, Sendable, Form.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Format {
    @Form(keys: .snake, arrays: .repeated)
    public struct ObjectValueValue: Hashable, Sendable, Form.Coded {
        public var type: String?

        public init(type: String? = nil) {
            self.type = type
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Voice {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output {
    public indirect enum Format: Hashable, Sendable, Form.Coded {
        case object(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Format.Object)
        case objectValue(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Format.ObjectValue)
        case objectValueValue(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Format.ObjectValueValue)
        public static var fields: OpenAI.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Format.Object.fields, node) { return .object(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Format.ObjectValue.fields, node) { return .objectValue(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Format.ObjectValueValue.fields, node) { return .objectValueValue(value) }
                    throw .shape(path: [], expected: "one of 3 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .object(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Format.Object.fields.serialize(value, into: &node)
                    case .objectValue(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Format.ObjectValue.fields.serialize(value, into: &node)
                    case .objectValueValue(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Format.ObjectValueValue.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output {
    public indirect enum Voice: Hashable, Sendable, Form.Coded {
        case any(String)
        case object(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Voice.Object)
        public static var fields: OpenAI.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = OpenAI.read(String.fields, node) { return .any(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Voice.Object.fields, node) { return .object(value) }
                    throw .shape(path: [], expected: "one of 2 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .any(let value): try String.fields.serialize(value, into: &node)
                    case .object(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Voice.Object.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio {
    @Form(keys: .snake, arrays: .repeated)
    public struct Input: Hashable, Sendable, Form.Coded {
        public var format: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Format?
        public var transcription: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Transcription?
        public var noiseReduction: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.NoiseReduction?
        public var turnDetection: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection?

        public init(
            format: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Format? = nil,
            transcription: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.Transcription? = nil,
            noiseReduction: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.NoiseReduction? = nil,
            turnDetection: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input.TurnDetection? = nil
        ) {
            self.format = format
            self.transcription = transcription
            self.noiseReduction = noiseReduction
            self.turnDetection = turnDetection
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio {
    @Form(keys: .snake, arrays: .repeated)
    public struct Output: Hashable, Sendable, Form.Coded {
        public var format: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Format?
        public var voice: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Voice?
        public var speed: Double?

        public init(
            format: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Format? = nil,
            voice: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output.Voice? = nil,
            speed: Double? = nil
        ) {
            self.format = format
            self.voice = voice
            self.speed = speed
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tracing {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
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

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.AllowedTools {
    @Form(keys: .snake, arrays: .repeated)
    public struct MCPToolFilter: Hashable, Sendable, Form.Coded {
        public var toolNames: [String]?
        public var readOnly: Bool?

        public init(toolNames: [String]? = nil, readOnly: Bool? = nil) {
            self.toolNames = toolNames
            self.readOnly = readOnly
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval.Object {
    @Form(keys: .snake, arrays: .repeated)
    public struct Always: Hashable, Sendable, Form.Coded {
        public var toolNames: [String]?
        public var readOnly: Bool?

        public init(toolNames: [String]? = nil, readOnly: Bool? = nil) {
            self.toolNames = toolNames
            self.readOnly = readOnly
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval.Object {
    @Form(keys: .snake, arrays: .repeated)
    public struct NeverValue: Hashable, Sendable, Form.Coded {
        public var toolNames: [String]?
        public var readOnly: Bool?

        public init(toolNames: [String]? = nil, readOnly: Bool? = nil) {
            self.toolNames = toolNames
            self.readOnly = readOnly
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        public var always: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval.Object.Always?
        public var never: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval.Object.NeverValue?

        public init(
            always: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval.Object.Always? = nil,
            never: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval.Object.NeverValue? = nil
        ) {
            self.always = always
            self.never = never
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval {
    public enum Choice: String, Hashable, Sendable, Form.Coded {
        case always
        case never
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool {
    public enum ConnectorId: String, Hashable, Sendable, Form.Coded {
        case connectorDropbox = "connector_dropbox"
        case connectorGmail = "connector_gmail"
        case connectorGooglecalendar = "connector_googlecalendar"
        case connectorGoogledrive = "connector_googledrive"
        case connectorMicrosoftteams = "connector_microsoftteams"
        case connectorOutlookcalendar = "connector_outlookcalendar"
        case connectorOutlookemail = "connector_outlookemail"
        case connectorSharepoint = "connector_sharepoint"
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool {
    public indirect enum AllowedTools: Hashable, Sendable, Form.Coded {
        case list([String])
        case mCPToolFilter(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.AllowedTools.MCPToolFilter)
        public static var fields: OpenAI.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = OpenAI.read(Form.Repeated(String.fields), node) { return .list(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.AllowedTools.MCPToolFilter.fields, node) { return .mCPToolFilter(value) }
                    throw .shape(path: [], expected: "one of 2 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .list(let value): try Form.Repeated(String.fields).serialize(value, into: &node)
                    case .mCPToolFilter(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.AllowedTools.MCPToolFilter.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool {
    public enum AllowedCallers: String, Hashable, Sendable, Form.Coded {
        case direct
        case programmatic
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool {
    public indirect enum RequireApproval: Hashable, Sendable, Form.Coded {
        case object(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval.Object)
        case choice(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval.Choice)
        public static var fields: OpenAI.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval.Object.fields, node) { return .object(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval.Choice.fields, node) { return .choice(value) }
                    throw .shape(path: [], expected: "one of 2 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .object(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval.Object.fields.serialize(value, into: &node)
                    case .choice(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval.Choice.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools {
    @Form(keys: .snake, arrays: .repeated)
    public struct RealtimeFunctionTool: Hashable, Sendable, Form.Coded {
        public var type: String?
        public var name: String?
        public var description: String?
        public var parameters: [String: String]?

        public init(type: String? = nil, name: String? = nil, description: String? = nil, parameters: [String: String]? = nil) {
            self.type = type
            self.name = name
            self.description = description
            self.parameters = parameters
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools {
    @Form(keys: .snake, arrays: .repeated)
    public struct MCPTool: Hashable, Sendable, Form.Coded {
        public var type: String
        public var serverLabel: String
        public var serverUrl: String?
        public var connectorId: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.ConnectorId?
        public var tunnelId: String?
        public var authorization: String?
        public var serverDescription: String?
        public var headers: [String: String]?
        public var allowedTools: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.AllowedTools?
        public var allowedCallers: [OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.AllowedCallers]?
        public var requireApproval: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval?
        public var deferLoading: Bool?

        public init(
            type: String,
            serverLabel: String,
            serverUrl: String? = nil,
            connectorId: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.ConnectorId? = nil,
            tunnelId: String? = nil,
            authorization: String? = nil,
            serverDescription: String? = nil,
            headers: [String: String]? = nil,
            allowedTools: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.AllowedTools? = nil,
            allowedCallers: [OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.AllowedCallers]? = nil,
            requireApproval: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.RequireApproval? = nil,
            deferLoading: Bool? = nil
        ) {
            self.type = type
            self.serverLabel = serverLabel
            self.serverUrl = serverUrl
            self.connectorId = connectorId
            self.tunnelId = tunnelId
            self.authorization = authorization
            self.serverDescription = serverDescription
            self.headers = headers
            self.allowedTools = allowedTools
            self.allowedCallers = allowedCallers
            self.requireApproval = requireApproval
            self.deferLoading = deferLoading
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.ToolChoice {
    public enum Choice: String, Hashable, Sendable, Form.Coded {
        case none
        case auto
        case required
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.ToolChoice {
    @Form(keys: .snake, arrays: .repeated)
    public struct ToolChoiceFunction: Hashable, Sendable, Form.Coded {
        public var type: String
        public var name: String

        public init(type: String, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.ToolChoice {
    @Form(keys: .snake, arrays: .repeated)
    public struct ToolChoiceMCP: Hashable, Sendable, Form.Coded {
        public var type: String
        public var serverLabel: String
        public var name: String?

        public init(type: String, serverLabel: String, name: String? = nil) {
            self.type = type
            self.serverLabel = serverLabel
            self.name = name
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Reasoning {
    public enum Effort: String, Hashable, Sendable, Form.Coded {
        case minimal
        case low
        case medium
        case high
        case xhigh
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Truncation.Object {
    @Form(keys: .snake, arrays: .repeated)
    public struct TokenLimits: Hashable, Sendable, Form.Coded {
        public var postInstructions: Int64?

        public init(postInstructions: Int64? = nil) {
            self.postInstructions = postInstructions
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Truncation {
    public enum Choice: String, Hashable, Sendable, Form.Coded {
        case auto
        case disabled
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Truncation {
    @Form(keys: .snake, arrays: .repeated)
    public struct Object: Hashable, Sendable, Form.Coded {
        public var type: String
        public var retentionRatio: Double
        public var tokenLimits: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Truncation.Object.TokenLimits?

        public init(type: String, retentionRatio: Double, tokenLimits: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Truncation.Object.TokenLimits? = nil) {
            self.type = type
            self.retentionRatio = retentionRatio
            self.tokenLimits = tokenLimits
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputTextContent.PromptCacheBreakpoint {
    public enum Ttl: String, Hashable, Sendable, Form.Coded {
        case _30M = "30m"
        case _12H = "12h"
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputTextContent {
    @Form(keys: .snake, arrays: .repeated)
    public struct PromptCacheBreakpoint: Hashable, Sendable, Form.Coded {
        public var mode: String
        public var ttl: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputTextContent.PromptCacheBreakpoint.Ttl?

        public init(mode: String, ttl: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputTextContent.PromptCacheBreakpoint.Ttl? = nil) {
            self.mode = mode
            self.ttl = ttl
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputImageContent.PromptCacheBreakpoint {
    public enum Ttl: String, Hashable, Sendable, Form.Coded {
        case _30M = "30m"
        case _12H = "12h"
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputImageContent {
    public enum Detail: String, Hashable, Sendable, Form.Coded {
        case low
        case high
        case auto
        case original
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputImageContent {
    @Form(keys: .snake, arrays: .repeated)
    public struct PromptCacheBreakpoint: Hashable, Sendable, Form.Coded {
        public var mode: String
        public var ttl: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputImageContent.PromptCacheBreakpoint.Ttl?

        public init(mode: String, ttl: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputImageContent.PromptCacheBreakpoint.Ttl? = nil) {
            self.mode = mode
            self.ttl = ttl
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputFileContent.PromptCacheBreakpoint {
    public enum Ttl: String, Hashable, Sendable, Form.Coded {
        case _30M = "30m"
        case _12H = "12h"
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputFileContent {
    @Form(keys: .snake, arrays: .repeated)
    public struct PromptCacheBreakpoint: Hashable, Sendable, Form.Coded {
        public var mode: String
        public var ttl: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputFileContent.PromptCacheBreakpoint.Ttl?

        public init(mode: String, ttl: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputFileContent.PromptCacheBreakpoint.Ttl? = nil) {
            self.mode = mode
            self.ttl = ttl
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputFileContent {
    public enum Detail: String, Hashable, Sendable, Form.Coded {
        case auto
        case low
        case high
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables {
    @Form(keys: .snake, arrays: .repeated)
    public struct InputTextContent: Hashable, Sendable, Form.Coded {
        public var type: String
        public var text: String
        public var promptCacheBreakpoint: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputTextContent.PromptCacheBreakpoint?

        public init(type: String, text: String, promptCacheBreakpoint: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputTextContent.PromptCacheBreakpoint? = nil) {
            self.type = type
            self.text = text
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables {
    @Form(keys: .snake, arrays: .repeated)
    public struct InputImageContent: Hashable, Sendable, Form.Coded {
        public var type: String
        public var detail: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputImageContent.Detail
        public var imageUrl: String?
        public var fileId: String?
        public var promptCacheBreakpoint: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputImageContent.PromptCacheBreakpoint?

        public init(
            type: String,
            detail: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputImageContent.Detail,
            imageUrl: String? = nil,
            fileId: String? = nil,
            promptCacheBreakpoint: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputImageContent.PromptCacheBreakpoint? = nil
        ) {
            self.type = type
            self.detail = detail
            self.imageUrl = imageUrl
            self.fileId = fileId
            self.promptCacheBreakpoint = promptCacheBreakpoint
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables {
    @Form(keys: .snake, arrays: .repeated)
    public struct InputFileContent: Hashable, Sendable, Form.Coded {
        public var type: String
        public var fileId: String?
        public var filename: String?
        public var fileData: String?
        public var promptCacheBreakpoint: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputFileContent.PromptCacheBreakpoint?
        public var fileUrl: String?
        public var detail: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputFileContent.Detail?

        public init(
            type: String,
            fileId: String? = nil,
            filename: String? = nil,
            fileData: String? = nil,
            promptCacheBreakpoint: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputFileContent.PromptCacheBreakpoint? = nil,
            fileUrl: String? = nil,
            detail: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputFileContent.Detail? = nil
        ) {
            self.type = type
            self.fileId = fileId
            self.filename = filename
            self.fileData = fileData
            self.promptCacheBreakpoint = promptCacheBreakpoint
            self.fileUrl = fileUrl
            self.detail = detail
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt {
    public indirect enum Variables: Hashable, Sendable, Form.Coded {
        case text(String)
        case inputTextContent(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputTextContent)
        case inputImageContent(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputImageContent)
        case inputFileContent(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputFileContent)
        public static var fields: OpenAI.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = OpenAI.read(String.fields, node) { return .text(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputTextContent.fields, node) { return .inputTextContent(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputImageContent.fields, node) { return .inputImageContent(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputFileContent.fields, node) { return .inputFileContent(value) }
                    throw .shape(path: [], expected: "one of 4 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .text(let value): try String.fields.serialize(value, into: &node)
                    case .inputTextContent(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputTextContent.fields.serialize(value, into: &node)
                    case .inputImageContent(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputImageContent.fields.serialize(value, into: &node)
                    case .inputFileContent(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables.InputFileContent.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session {
    public enum OutputModalities: String, Hashable, Sendable, Form.Coded {
        case text
        case audio
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session {
    @Form(keys: .snake, arrays: .repeated)
    public struct Audio: Hashable, Sendable, Form.Coded {
        public var input: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input?
        public var output: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output?

        public init(input: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Input? = nil, output: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio.Output? = nil) {
            self.input = input
            self.output = output
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session {
    public indirect enum Tracing: Hashable, Sendable, Form.Coded {
        case auto(String)
        case object(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tracing.Object)
        public static var fields: OpenAI.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = OpenAI.read(String.fields, node) { return .auto(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tracing.Object.fields, node) { return .object(value) }
                    throw .shape(path: [], expected: "one of 2 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .auto(let value): try String.fields.serialize(value, into: &node)
                    case .object(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tracing.Object.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session {
    public indirect enum Tools: Hashable, Sendable, Form.Coded {
        case realtimeFunctionTool(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.RealtimeFunctionTool)
        case mCPTool(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool)
        public static var fields: OpenAI.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.RealtimeFunctionTool.fields, node) { return .realtimeFunctionTool(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.fields, node) { return .mCPTool(value) }
                    throw .shape(path: [], expected: "one of 2 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .realtimeFunctionTool(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.RealtimeFunctionTool.fields.serialize(value, into: &node)
                    case .mCPTool(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools.MCPTool.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session {
    public indirect enum ToolChoice: Hashable, Sendable, Form.Coded {
        case choice(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.ToolChoice.Choice)
        case toolChoiceFunction(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.ToolChoice.ToolChoiceFunction)
        case toolChoiceMCP(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.ToolChoice.ToolChoiceMCP)
        public static var fields: OpenAI.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.ToolChoice.Choice.fields, node) { return .choice(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.ToolChoice.ToolChoiceFunction.fields, node) { return .toolChoiceFunction(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.ToolChoice.ToolChoiceMCP.fields, node) { return .toolChoiceMCP(value) }
                    throw .shape(path: [], expected: "one of 3 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .choice(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.ToolChoice.Choice.fields.serialize(value, into: &node)
                    case .toolChoiceFunction(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.ToolChoice.ToolChoiceFunction.fields.serialize(value, into: &node)
                    case .toolChoiceMCP(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.ToolChoice.ToolChoiceMCP.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session {
    @Form(keys: .snake, arrays: .repeated)
    public struct Reasoning: Hashable, Sendable, Form.Coded {
        public var effort: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Reasoning.Effort?

        public init(effort: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Reasoning.Effort? = nil) {
            self.effort = effort
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session {
    public indirect enum MaxOutputTokens: Hashable, Sendable, Form.Coded {
        case integer(Int64)
        case inf(String)
        public static var fields: OpenAI.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = OpenAI.read(Int64.fields, node) { return .integer(value) }
                    if let value = OpenAI.read(String.fields, node) { return .inf(value) }
                    throw .shape(path: [], expected: "one of 2 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .integer(let value): try Int64.fields.serialize(value, into: &node)
                    case .inf(let value): try String.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session {
    public indirect enum Truncation: Hashable, Sendable, Form.Coded {
        case choice(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Truncation.Choice)
        case object(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Truncation.Object)
        public static var fields: OpenAI.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Truncation.Choice.fields, node) { return .choice(value) }
                    if let value = OpenAI.read(OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Truncation.Object.fields, node) { return .object(value) }
                    throw .shape(path: [], expected: "one of 2 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .choice(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Truncation.Choice.fields.serialize(value, into: &node)
                    case .object(let value): try OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Truncation.Object.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values.Session {
    @Form(keys: .snake, arrays: .repeated)
    public struct Prompt: Hashable, Sendable, Form.Coded {
        public var id: String
        public var version: String?
        public var variables: [String: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables]?

        public init(id: String, version: String? = nil, variables: [String: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt.Variables]? = nil) {
            self.id = id
            self.version = version
            self.variables = variables
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Create.Values {
    @Form(keys: .snake, arrays: .repeated)
    public struct Session: Hashable, Sendable, Form.Coded {
        public var type: String
        public var outputModalities: [OpenAI.API.Realtime.Calls.Request.Create.Values.Session.OutputModalities]?
        public var model: String?
        public var instructions: String?
        public var audio: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio?
        public var include: [String]?
        public var tracing: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tracing?
        public var tools: [OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools]?
        public var toolChoice: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.ToolChoice?
        public var parallelToolCalls: Bool?
        public var reasoning: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Reasoning?
        public var maxOutputTokens: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.MaxOutputTokens?
        public var truncation: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Truncation?
        public var prompt: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt?

        public init(
            type: String,
            outputModalities: [OpenAI.API.Realtime.Calls.Request.Create.Values.Session.OutputModalities]? = nil,
            model: String? = nil,
            instructions: String? = nil,
            audio: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Audio? = nil,
            include: [String]? = nil,
            tracing: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tracing? = nil,
            tools: [OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Tools]? = nil,
            toolChoice: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.ToolChoice? = nil,
            parallelToolCalls: Bool? = nil,
            reasoning: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Reasoning? = nil,
            maxOutputTokens: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.MaxOutputTokens? = nil,
            truncation: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Truncation? = nil,
            prompt: OpenAI.API.Realtime.Calls.Request.Create.Values.Session.Prompt? = nil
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

extension OpenAI.API.Realtime.Calls.Request.Accept.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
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
        public var rawValue: String {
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
}

extension OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.NoiseReduction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case nearField
        case farField
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "near_field": .nearField
                case "far_field": .farField
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .nearField: "near_field"
            case .farField: "far_field"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.ObjectValue {
    public enum Eagerness: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case medium
        case high
        case auto
        case other(String)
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
        public var rawValue: String {
            switch self {
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .auto: "auto"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var threshold: Double?
        public var prefixPaddingMs: Int64?
        public var silenceDurationMs: Int64?
        public var createResponse: Bool?
        public var interruptResponse: Bool?
        public var idleTimeoutMs: Int64?

        public init(
            type: String,
            threshold: Double? = nil,
            prefixPaddingMs: Int64? = nil,
            silenceDurationMs: Int64? = nil,
            createResponse: Bool? = nil,
            interruptResponse: Bool? = nil,
            idleTimeoutMs: Int64? = nil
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

extension OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var eagerness: OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.ObjectValue.Eagerness?
        public var createResponse: Bool?
        public var interruptResponse: Bool?

        public init(
            type: String,
            eagerness: OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.ObjectValue.Eagerness? = nil,
            createResponse: Bool? = nil,
            interruptResponse: Bool? = nil
        ) {
            self.type = type
            self.eagerness = eagerness
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoiseReduction: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.NoiseReduction.TypeValue?
        public var strength: Double?

        public init(type: OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.NoiseReduction.TypeValue? = nil, strength: Double? = nil) {
            self.type = type
            self.strength = strength
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input {
    public enum TurnDetection: Hashable, Sendable, JSON.Coded {
        indirect case object(OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.Object)
        indirect case objectValue(OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.ObjectValue)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("server_vad") { return .object(try OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.Object.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("semantic_vad") {
                        return .objectValue(try OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.ObjectValue.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.Object.coder.json(value)
                    case .objectValue(let value): try OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection.ObjectValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Accept.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.RealtimeAudioFormats?
        public var transcription: OpenAI.AudioTranscription?
        public var noiseReduction: OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.NoiseReduction?
        public var turnDetection: OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection?

        public init(
            format: OpenAI.RealtimeAudioFormats? = nil,
            transcription: OpenAI.AudioTranscription? = nil,
            noiseReduction: OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.NoiseReduction? = nil,
            turnDetection: OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input.TurnDetection? = nil
        ) {
            self.format = format
            self.transcription = transcription
            self.noiseReduction = noiseReduction
            self.turnDetection = turnDetection
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Accept.Audio {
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

extension OpenAI.API.Realtime.Calls.Request.Accept.Tracing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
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

extension OpenAI.API.Realtime.Calls.Request.Accept.ToolChoice {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case none
        case auto
        case required
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "none": .none
                case "auto": .auto
                case "required": .required
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .none: "none"
            case .auto: "auto"
            case .required: "required"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Accept.Prompt {
    public enum Variables: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case inputTextContent(OpenAI.InputTextContent)
        indirect case inputImageContent(OpenAI.InputImageContent)
        indirect case inputFileContent(OpenAI.InputFileContent)
        case other(JSON)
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
}

extension OpenAI.API.Realtime.Calls.Request.Accept {
    public enum OutputModalities: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case text
        case audio
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "text": .text
                case "audio": .audio
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .text: "text"
            case .audio: "audio"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Accept {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.API.Realtime.Calls.Request.Accept.Model.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString
                        && [
                            .string("gpt-realtime"), .string("gpt-realtime-1.5"), .string("gpt-realtime-2"), .string("gpt-realtime-2.1"), .string("gpt-realtime-2.1-mini"),
                            .string("gpt-realtime-2025-08-28"), .string("gpt-4o-realtime-preview"), .string("gpt-4o-realtime-preview-2024-10-01"), .string("gpt-4o-realtime-preview-2024-12-17"),
                            .string("gpt-4o-realtime-preview-2025-06-03"), .string("gpt-4o-mini-realtime-preview"), .string("gpt-4o-mini-realtime-preview-2024-12-17"), .string("gpt-realtime-mini"),
                            .string("gpt-realtime-mini-2025-10-06"), .string("gpt-realtime-mini-2025-12-15"), .string("gpt-audio-1.5"), .string("gpt-audio-mini"), .string("gpt-audio-mini-2025-10-06"),
                            .string("gpt-audio-mini-2025-12-15"),
                        ].contains(json)
                    {
                        return .choice(try OpenAI.API.Realtime.Calls.Request.Accept.Model.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.API.Realtime.Calls.Request.Accept.Model.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Accept {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var input: OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input?
        public var output: OpenAI.API.Realtime.Calls.Request.Accept.Audio.Output?

        public init(input: OpenAI.API.Realtime.Calls.Request.Accept.Audio.Input? = nil, output: OpenAI.API.Realtime.Calls.Request.Accept.Audio.Output? = nil) {
            self.input = input
            self.output = output
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Accept {
    public enum Tracing: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case object(OpenAI.API.Realtime.Calls.Request.Accept.Tracing.Object)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                    if json.isObject { return .object(try OpenAI.API.Realtime.Calls.Request.Accept.Tracing.Object.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .auto(let value): try String.coder.json(value)
                    case .object(let value): try OpenAI.API.Realtime.Calls.Request.Accept.Tracing.Object.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Accept {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case realtimeFunctionTool(OpenAI.RealtimeFunctionTool)
        indirect case mCPTool(OpenAI.MCPTool)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("mcp") { return .mCPTool(try OpenAI.MCPTool.coder.parse(json: json)) }
                    if json.isObject { return .realtimeFunctionTool(try OpenAI.RealtimeFunctionTool.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .realtimeFunctionTool(let value): try OpenAI.RealtimeFunctionTool.coder.json(value)
                    case .mCPTool(let value): try OpenAI.MCPTool.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Accept {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenAI.API.Realtime.Calls.Request.Accept.ToolChoice.Choice)
        indirect case toolChoiceFunction(OpenAI.ToolChoiceFunction)
        indirect case toolChoiceMCP(OpenAI.ToolChoiceMCP)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function") { return .toolChoiceFunction(try OpenAI.ToolChoiceFunction.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp") { return .toolChoiceMCP(try OpenAI.ToolChoiceMCP.coder.parse(json: json)) }
                    if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                        return .choice(try OpenAI.API.Realtime.Calls.Request.Accept.ToolChoice.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .choice(let value): try OpenAI.API.Realtime.Calls.Request.Accept.ToolChoice.Choice.coder.json(value)
                    case .toolChoiceFunction(let value): try OpenAI.ToolChoiceFunction.coder.json(value)
                    case .toolChoiceMCP(let value): try OpenAI.ToolChoiceMCP.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Realtime.Calls.Request.Accept {
    public enum MaxOutputTokens: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case inf(String)
        case other(JSON)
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
}

extension OpenAI.API.Realtime.Calls.Request.Accept {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prompt: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: String?
        public var variables: [String: OpenAI.API.Realtime.Calls.Request.Accept.Prompt.Variables]?

        public init(id: String, version: String? = nil, variables: [String: OpenAI.API.Realtime.Calls.Request.Accept.Prompt.Variables]? = nil) {
            self.id = id
            self.version = version
            self.variables = variables
        }
    }
}
