public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealtimeSessionCreateResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var object: String?
        public var expiresAt: Int64?
        public var include: [String]?
        public var model: String?
        public var outputModalities: JSON?
        public var instructions: String?
        public var audio: OpenAI.RealtimeSessionCreateResponse.Audio?
        public var tracing: OpenAI.RealtimeSessionCreateResponse.Tracing?
        public var turnDetection: OpenAI.RealtimeSessionCreateResponse.TurnDetection?
        public var tools: [OpenAI.RealtimeFunctionTool]?
        public var toolChoice: String?
        public var maxOutputTokens: OpenAI.RealtimeSessionCreateResponse.MaxOutputTokens?

        public init(
            id: String? = nil,
            object: String? = nil,
            expiresAt: Int64? = nil,
            include: [String]? = nil,
            model: String? = nil,
            outputModalities: JSON? = nil,
            instructions: String? = nil,
            audio: OpenAI.RealtimeSessionCreateResponse.Audio? = nil,
            tracing: OpenAI.RealtimeSessionCreateResponse.Tracing? = nil,
            turnDetection: OpenAI.RealtimeSessionCreateResponse.TurnDetection? = nil,
            tools: [OpenAI.RealtimeFunctionTool]? = nil,
            toolChoice: String? = nil,
            maxOutputTokens: OpenAI.RealtimeSessionCreateResponse.MaxOutputTokens? = nil
        ) {
            self.id = id
            self.object = object
            self.expiresAt = expiresAt
            self.include = include
            self.model = model
            self.outputModalities = outputModalities
            self.instructions = instructions
            self.audio = audio
            self.tracing = tracing
            self.turnDetection = turnDetection
            self.tools = tools
            self.toolChoice = toolChoice
            self.maxOutputTokens = maxOutputTokens
        }
    }
}

extension OpenAI.RealtimeSessionCreateResponse.Audio.Input.NoiseReduction.TypeValue {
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

extension OpenAI.RealtimeSessionCreateResponse.Audio.Input.NoiseReduction {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case nearField
        case farField
        case other(String)
    }
}

extension OpenAI.RealtimeSessionCreateResponse.Audio.Input {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoiseReduction: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.RealtimeSessionCreateResponse.Audio.Input.NoiseReduction.TypeValue?

        public init(type: OpenAI.RealtimeSessionCreateResponse.Audio.Input.NoiseReduction.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension OpenAI.RealtimeSessionCreateResponse.Audio.Input {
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

extension OpenAI.RealtimeSessionCreateResponse.Audio {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Input: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.RealtimeAudioFormats?
        public var transcription: OpenAI.AudioTranscriptionResponse?
        public var noiseReduction: OpenAI.RealtimeSessionCreateResponse.Audio.Input.NoiseReduction?
        public var turnDetection: OpenAI.RealtimeSessionCreateResponse.Audio.Input.TurnDetection?

        public init(
            format: OpenAI.RealtimeAudioFormats? = nil,
            transcription: OpenAI.AudioTranscriptionResponse? = nil,
            noiseReduction: OpenAI.RealtimeSessionCreateResponse.Audio.Input.NoiseReduction? = nil,
            turnDetection: OpenAI.RealtimeSessionCreateResponse.Audio.Input.TurnDetection? = nil
        ) {
            self.format = format
            self.transcription = transcription
            self.noiseReduction = noiseReduction
            self.turnDetection = turnDetection
        }
    }
}

extension OpenAI.RealtimeSessionCreateResponse.Audio {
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

extension OpenAI.RealtimeSessionCreateResponse.Tracing {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                if json.isObject { return .tracingConfiguration(try OpenAI.RealtimeSessionCreateResponse.Tracing.TracingConfiguration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .auto(let value): try String.coder.json(value)
                case .tracingConfiguration(let value): try OpenAI.RealtimeSessionCreateResponse.Tracing.TracingConfiguration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.RealtimeSessionCreateResponse.Tracing {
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

extension OpenAI.RealtimeSessionCreateResponse.MaxOutputTokens {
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

extension OpenAI.RealtimeSessionCreateResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Audio: Hashable, Sendable, JSON.Coded {
        public var input: OpenAI.RealtimeSessionCreateResponse.Audio.Input?
        public var output: OpenAI.RealtimeSessionCreateResponse.Audio.Output?

        public init(input: OpenAI.RealtimeSessionCreateResponse.Audio.Input? = nil, output: OpenAI.RealtimeSessionCreateResponse.Audio.Output? = nil) {
            self.input = input
            self.output = output
        }
    }
}

extension OpenAI.RealtimeSessionCreateResponse {
    public enum Tracing: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case tracingConfiguration(OpenAI.RealtimeSessionCreateResponse.Tracing.TracingConfiguration)
        case other(JSON)
    }
}

extension OpenAI.RealtimeSessionCreateResponse {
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

extension OpenAI.RealtimeSessionCreateResponse {
    public enum MaxOutputTokens: Hashable, Sendable, JSON.Coded {
        indirect case integer(Int64)
        indirect case inf(String)
        case other(JSON)
    }
}
