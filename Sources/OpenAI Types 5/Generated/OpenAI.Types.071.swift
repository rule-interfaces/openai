public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeSessionCreateResponseGA: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RealtimeSessionCreateResponseGA.TypeValue
        public var id: String
        public let object: OpenAI.RealtimeSessionCreateResponseGA.Object
        public var expiresAt: Int64?
        public var outputModalities: [OpenAI.RealtimeSessionCreateResponseGA.OutputModalities]?
        public var model: OpenAI.RealtimeSessionCreateResponseGA.Model?
        public var instructions: String?
        public var audio: OpenAI.RealtimeSessionCreateResponseGA.Audio?
        public var include: [String]?
        public var tracing: OpenAI.RealtimeSessionCreateResponseGA.Tracing?
        public var tools: [OpenAI.RealtimeSessionCreateResponseGA.Tools]?
        public var toolChoice: OpenAI.RealtimeSessionCreateResponseGA.ToolChoice?
        public var reasoning: OpenAI.RealtimeReasoning?
        public var maxOutputTokens: OpenAI.RealtimeSessionCreateResponseGA.MaxOutputTokens?
        public var truncation: OpenAI.RealtimeTruncation?
        public var prompt: OpenAI.RealtimeSessionCreateResponseGA.Prompt?

        public init(
            id: String,
            expiresAt: Int64? = nil,
            outputModalities: [OpenAI.RealtimeSessionCreateResponseGA.OutputModalities]? = nil,
            model: OpenAI.RealtimeSessionCreateResponseGA.Model? = nil,
            instructions: String? = nil,
            audio: OpenAI.RealtimeSessionCreateResponseGA.Audio? = nil,
            include: [String]? = nil,
            tracing: OpenAI.RealtimeSessionCreateResponseGA.Tracing? = nil,
            tools: [OpenAI.RealtimeSessionCreateResponseGA.Tools]? = nil,
            toolChoice: OpenAI.RealtimeSessionCreateResponseGA.ToolChoice? = nil,
            reasoning: OpenAI.RealtimeReasoning? = nil,
            maxOutputTokens: OpenAI.RealtimeSessionCreateResponseGA.MaxOutputTokens? = nil,
            truncation: OpenAI.RealtimeTruncation? = nil,
            prompt: OpenAI.RealtimeSessionCreateResponseGA.Prompt? = nil
        ) {
            self.id = id
            self.expiresAt = expiresAt
            self.outputModalities = outputModalities
            self.model = model
            self.instructions = instructions
            self.audio = audio
            self.include = include
            self.tracing = tracing
            self.tools = tools
            self.toolChoice = toolChoice
            self.reasoning = reasoning
            self.maxOutputTokens = maxOutputTokens
            self.truncation = truncation
            self.prompt = prompt
            self.type = .realtime
            self.object = .realtimeSession
        }

        private init(
            type: OpenAI.RealtimeSessionCreateResponseGA.TypeValue,
            id: String,
            object: OpenAI.RealtimeSessionCreateResponseGA.Object,
            expiresAt: Int64?,
            outputModalities: [OpenAI.RealtimeSessionCreateResponseGA.OutputModalities]?,
            model: OpenAI.RealtimeSessionCreateResponseGA.Model?,
            instructions: String?,
            audio: OpenAI.RealtimeSessionCreateResponseGA.Audio?,
            include: [String]?,
            tracing: OpenAI.RealtimeSessionCreateResponseGA.Tracing?,
            tools: [OpenAI.RealtimeSessionCreateResponseGA.Tools]?,
            toolChoice: OpenAI.RealtimeSessionCreateResponseGA.ToolChoice?,
            reasoning: OpenAI.RealtimeReasoning?,
            maxOutputTokens: OpenAI.RealtimeSessionCreateResponseGA.MaxOutputTokens?,
            truncation: OpenAI.RealtimeTruncation?,
            prompt: OpenAI.RealtimeSessionCreateResponseGA.Prompt?
        ) {
            self.type = type
            self.id = id
            self.object = object
            self.expiresAt = expiresAt
            self.outputModalities = outputModalities
            self.model = model
            self.instructions = instructions
            self.audio = audio
            self.include = include
            self.tracing = tracing
            self.tools = tools
            self.toolChoice = toolChoice
            self.reasoning = reasoning
            self.maxOutputTokens = maxOutputTokens
            self.truncation = truncation
            self.prompt = prompt
        }
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RealtimeSessionCreateResponseGA.Object {
    public var description: String { rawValue }
}

extension OpenAI.RealtimeSessionCreateResponseGA.OutputModalities {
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

extension OpenAI.RealtimeSessionCreateResponseGA.Model.Choice {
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

extension OpenAI.RealtimeSessionCreateResponseGA.Model {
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
                    return .choice(try OpenAI.RealtimeSessionCreateResponseGA.Model.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.RealtimeSessionCreateResponseGA.Model.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA.Model {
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

extension OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.NoiseReduction.TypeValue {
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

extension OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.NoiseReduction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nearField
        case farField
        case other(String)
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.ServerVad.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.ServerVad {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case serverVad = "server_vad"
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.SemanticVad.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.SemanticVad.Eagerness {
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

extension OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.SemanticVad {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case semanticVad = "semantic_vad"
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.SemanticVad {
    public enum Eagerness: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case auto
        case other(String)
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("server_vad") { return .serverVad(try OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.ServerVad.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("semantic_vad") {
                    return .semanticVad(try OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.SemanticVad.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .serverVad(let value): try OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.ServerVad.coder.json(value)
                case .semanticVad(let value): try OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.SemanticVad.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServerVad: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.ServerVad.TypeValue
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
            type: OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.ServerVad.TypeValue,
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

extension OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SemanticVad: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.SemanticVad.TypeValue
        public var eagerness: OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.SemanticVad.Eagerness?
        public var createResponse: Bool?
        public var interruptResponse: Bool?

        public init(eagerness: OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.SemanticVad.Eagerness? = nil, createResponse: Bool? = nil, interruptResponse: Bool? = nil) {
            self.eagerness = eagerness
            self.createResponse = createResponse
            self.interruptResponse = interruptResponse
            self.type = .semanticVad
        }

        private init(
            type: OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.SemanticVad.TypeValue,
            eagerness: OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.SemanticVad.Eagerness?,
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

extension OpenAI.RealtimeSessionCreateResponseGA.Audio.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoiseReduction: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.NoiseReduction.TypeValue?
        public var strength: Double?

        public init(type: OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.NoiseReduction.TypeValue? = nil, strength: Double? = nil) {
            self.type = type
            self.strength = strength
        }
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA.Audio.Input {
    public enum TurnDetection: Hashable, Sendable, JSON.Coded {
        indirect case serverVad(OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.ServerVad)
        indirect case semanticVad(OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection.SemanticVad)
        case other(JSON)
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.RealtimeAudioFormats?
        public var transcription: OpenAI.AudioTranscriptionResponse?
        public var noiseReduction: OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.NoiseReduction?
        public var turnDetection: OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection?

        public init(
            format: OpenAI.RealtimeAudioFormats? = nil,
            transcription: OpenAI.AudioTranscriptionResponse? = nil,
            noiseReduction: OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.NoiseReduction? = nil,
            turnDetection: OpenAI.RealtimeSessionCreateResponseGA.Audio.Input.TurnDetection? = nil
        ) {
            self.format = format
            self.transcription = transcription
            self.noiseReduction = noiseReduction
            self.turnDetection = turnDetection
        }
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Output: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.RealtimeAudioFormats?
        public var voice: OpenAI.VoiceIdsShared?
        public var speed: Double?

        public init(format: OpenAI.RealtimeAudioFormats? = nil, voice: OpenAI.VoiceIdsShared? = nil, speed: Double? = nil) {
            self.format = format
            self.voice = voice
            self.speed = speed
        }
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA.Tracing {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isObject { return .tracingConfiguration(try OpenAI.RealtimeSessionCreateResponseGA.Tracing.TracingConfiguration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .tracingConfiguration(let value): try OpenAI.RealtimeSessionCreateResponseGA.Tracing.TracingConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA.Tracing {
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

extension OpenAI.RealtimeSessionCreateResponseGA.Tools {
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

extension OpenAI.RealtimeSessionCreateResponseGA.ToolChoice.Choice {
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

extension OpenAI.RealtimeSessionCreateResponseGA.ToolChoice {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("function") { return .toolChoiceFunction(try OpenAI.ToolChoiceFunction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("mcp") { return .toolChoiceMcp(try OpenAI.ToolChoiceMCP.coder.parse(json: json)) }
                if json.isString && [.string("none"), .string("auto"), .string("required")].contains(json) {
                    return .choice(try OpenAI.RealtimeSessionCreateResponseGA.ToolChoice.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try OpenAI.RealtimeSessionCreateResponseGA.ToolChoice.Choice.coder.json(value)
                case .toolChoiceFunction(let value): try OpenAI.ToolChoiceFunction.coder.json(value)
                case .toolChoiceMcp(let value): try OpenAI.ToolChoiceMCP.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA.ToolChoice {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case auto
        case required
        case other(String)
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA.MaxOutputTokens {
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

extension OpenAI.RealtimeSessionCreateResponseGA.Prompt.Variables {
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

extension OpenAI.RealtimeSessionCreateResponseGA.Prompt {
    public enum Variables: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case inputTextContent(OpenAI.InputTextContent)
        indirect case inputImageContent(OpenAI.InputImageContent)
        indirect case inputFileContent(OpenAI.InputFileContent)
        case other(JSON)
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case realtime
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case realtimeSession = "realtime.session"
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA {
    public enum OutputModalities: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case audio
        case other(String)
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.RealtimeSessionCreateResponseGA.Model.Choice)
        case other(JSON)
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var input: OpenAI.RealtimeSessionCreateResponseGA.Audio.Input?
        public var output: OpenAI.RealtimeSessionCreateResponseGA.Audio.Output?

        public init(input: OpenAI.RealtimeSessionCreateResponseGA.Audio.Input? = nil, output: OpenAI.RealtimeSessionCreateResponseGA.Audio.Output? = nil) {
            self.input = input
            self.output = output
        }
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA {
    public enum Tracing: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case tracingConfiguration(OpenAI.RealtimeSessionCreateResponseGA.Tracing.TracingConfiguration)
        case other(JSON)
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA {
    public enum Tools: Hashable, Sendable, JSON.Coded {
        indirect case realtimeFunctionTool(OpenAI.RealtimeFunctionTool)
        indirect case mcpTool(OpenAI.MCPTool)
        case other(JSON)
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA {
    public enum ToolChoice: Hashable, Sendable, JSON.Coded {
        indirect case choice(OpenAI.RealtimeSessionCreateResponseGA.ToolChoice.Choice)
        indirect case toolChoiceFunction(OpenAI.ToolChoiceFunction)
        indirect case toolChoiceMcp(OpenAI.ToolChoiceMCP)
        case other(JSON)
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA {
    public enum MaxOutputTokens: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case inf(String)
        case other(JSON)
    }
}

extension OpenAI.RealtimeSessionCreateResponseGA {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prompt: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var version: String?
        public var variables: [String: OpenAI.RealtimeSessionCreateResponseGA.Prompt.Variables]?

        public init(id: String, version: String? = nil, variables: [String: OpenAI.RealtimeSessionCreateResponseGA.Prompt.Variables]? = nil) {
            self.id = id
            self.version = version
            self.variables = variables
        }
    }
}
