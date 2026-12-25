public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON

extension OpenAI.API.Audio {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transcriptions: Transcriptions.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.Audio.Transcriptions.Request.Create) async throws(OpenAI.Failure) -> OpenAI.API.Audio.Transcriptions.Reply.Create
        }
    }
}

extension OpenAI.API.Audio.Transcriptions: HTTP.Interface {}

extension OpenAI.API.Audio.Transcriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio/transcriptions"
        HTTP.Body.multipart(OpenAI.API.Audio.Transcriptions.Request.Create.self)
    }
}

extension OpenAI.API.Audio.Transcriptions {
    public enum Request {}
}

extension OpenAI.API.Audio.Transcriptions.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var model: String
        public var language: String?
        public var languages: [String]?
        public var keywords: [String]?
        public var prompt: String?
        public var responseFormat: OpenAI.API.Audio.Transcriptions.Request.Create.Values.ResponseFormat?
        public var temperature: Double?
        public var include: [String]?
        public var timestampGranularities: [OpenAI.API.Audio.Transcriptions.Request.Create.Values.TimestampGranularities]?
        public var stream: Bool?
        public var chunkingStrategy: OpenAI.API.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy?
        public var knownSpeakerNames: [String]?
        public var knownSpeakerReferences: [String]?

        public init(
            file: HTTP.Body.Multipart.File,
            model: String,
            language: String? = nil,
            languages: [String]? = nil,
            keywords: [String]? = nil,
            prompt: String? = nil,
            responseFormat: OpenAI.API.Audio.Transcriptions.Request.Create.Values.ResponseFormat? = nil,
            temperature: Double? = nil,
            include: [String]? = nil,
            timestampGranularities: [OpenAI.API.Audio.Transcriptions.Request.Create.Values.TimestampGranularities]? = nil,
            stream: Bool? = nil,
            chunkingStrategy: OpenAI.API.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy? = nil,
            knownSpeakerNames: [String]? = nil,
            knownSpeakerReferences: [String]? = nil
        ) {
            self.file = file
            self.model = model
            self.language = language
            self.languages = languages
            self.keywords = keywords
            self.prompt = prompt
            self.responseFormat = responseFormat
            self.temperature = temperature
            self.include = include
            self.timestampGranularities = timestampGranularities
            self.stream = stream
            self.chunkingStrategy = chunkingStrategy
            self.knownSpeakerNames = knownSpeakerNames
            self.knownSpeakerReferences = knownSpeakerReferences
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            guard let file = files["file"]?.first else { return nil }
            self.init(
                file: file,
                model: values.model,
                language: values.language,
                languages: values.languages,
                keywords: values.keywords,
                prompt: values.prompt,
                responseFormat: values.responseFormat,
                temperature: values.temperature,
                include: values.include,
                timestampGranularities: values.timestampGranularities,
                stream: values.stream,
                chunkingStrategy: values.chunkingStrategy,
                knownSpeakerNames: values.knownSpeakerNames,
                knownSpeakerReferences: values.knownSpeakerReferences
            )
        }

        public var values: Values {
            .init(
                model: model,
                language: language,
                languages: languages,
                keywords: keywords,
                prompt: prompt,
                responseFormat: responseFormat,
                temperature: temperature,
                include: include,
                timestampGranularities: timestampGranularities,
                stream: stream,
                chunkingStrategy: chunkingStrategy,
                knownSpeakerNames: knownSpeakerNames,
                knownSpeakerReferences: knownSpeakerReferences
            )
        }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            var parts: [String: [HTTP.Body.Multipart.File]] = [:]
            parts["file"] = [file]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var model: String
            public var language: String?
            public var languages: [String]?
            public var keywords: [String]?
            public var prompt: String?
            public var responseFormat: OpenAI.API.Audio.Transcriptions.Request.Create.Values.ResponseFormat?
            public var temperature: Double?
            public var include: [String]?
            public var timestampGranularities: [OpenAI.API.Audio.Transcriptions.Request.Create.Values.TimestampGranularities]?
            public var stream: Bool?
            public var chunkingStrategy: OpenAI.API.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy?
            public var knownSpeakerNames: [String]?
            public var knownSpeakerReferences: [String]?

            public init(
                model: String,
                language: String? = nil,
                languages: [String]? = nil,
                keywords: [String]? = nil,
                prompt: String? = nil,
                responseFormat: OpenAI.API.Audio.Transcriptions.Request.Create.Values.ResponseFormat? = nil,
                temperature: Double? = nil,
                include: [String]? = nil,
                timestampGranularities: [OpenAI.API.Audio.Transcriptions.Request.Create.Values.TimestampGranularities]? = nil,
                stream: Bool? = nil,
                chunkingStrategy: OpenAI.API.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy? = nil,
                knownSpeakerNames: [String]? = nil,
                knownSpeakerReferences: [String]? = nil
            ) {
                self.model = model
                self.language = language
                self.languages = languages
                self.keywords = keywords
                self.prompt = prompt
                self.responseFormat = responseFormat
                self.temperature = temperature
                self.include = include
                self.timestampGranularities = timestampGranularities
                self.stream = stream
                self.chunkingStrategy = chunkingStrategy
                self.knownSpeakerNames = knownSpeakerNames
                self.knownSpeakerReferences = knownSpeakerReferences
            }
        }
    }
}

extension OpenAI.API.Audio.Transcriptions {
    public enum Reply {}
}

extension OpenAI.API.Audio.Transcriptions.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case createTranscriptionResponseJson(OpenAI.CreateTranscriptionResponseJson)
        indirect case createTranscriptionResponseDiarizedJson(OpenAI.CreateTranscriptionResponseDiarizedJson)
        indirect case createTranscriptionResponseVerboseJson(OpenAI.CreateTranscriptionResponseVerboseJson)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["task"] == .string("transcribe") {
                        return .createTranscriptionResponseDiarizedJson(try OpenAI.CreateTranscriptionResponseDiarizedJson.coder.parse(json: json))
                    }
                    if json.isObject && OpenAI.has(json, ["language", "duration", "text"]) {
                        return .createTranscriptionResponseVerboseJson(try OpenAI.CreateTranscriptionResponseVerboseJson.coder.parse(json: json))
                    }
                    if json.isObject && OpenAI.has(json, ["text"]) { return .createTranscriptionResponseJson(try OpenAI.CreateTranscriptionResponseJson.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .createTranscriptionResponseJson(let value): try OpenAI.CreateTranscriptionResponseJson.coder.json(value)
                    case .createTranscriptionResponseDiarizedJson(let value): try OpenAI.CreateTranscriptionResponseDiarizedJson.coder.json(value)
                    case .createTranscriptionResponseVerboseJson(let value): try OpenAI.CreateTranscriptionResponseVerboseJson.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy {
    @Form(keys: .snake, arrays: .repeated)
    public struct VadConfig: Hashable, Sendable, Form.Coded {
        public var type: String
        public var prefixPaddingMs: Int64?
        public var silenceDurationMs: Int64?
        public var threshold: Double?

        public init(type: String, prefixPaddingMs: Int64? = nil, silenceDurationMs: Int64? = nil, threshold: Double? = nil) {
            self.type = type
            self.prefixPaddingMs = prefixPaddingMs
            self.silenceDurationMs = silenceDurationMs
            self.threshold = threshold
        }
    }
}

extension OpenAI.API.Audio.Transcriptions.Request.Create.Values {
    public enum ResponseFormat: String, Hashable, Sendable, Form.Coded {
        case json
        case text
        case srt
        case verboseJson = "verbose_json"
        case vtt
        case diarizedJson = "diarized_json"
    }
}

extension OpenAI.API.Audio.Transcriptions.Request.Create.Values {
    public enum TimestampGranularities: String, Hashable, Sendable, Form.Coded {
        case word
        case segment
    }
}

extension OpenAI.API.Audio.Transcriptions.Request.Create.Values {
    public indirect enum ChunkingStrategy: Hashable, Sendable, Form.Coded {
        case auto(String)
        case vadConfig(OpenAI.API.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy.VadConfig)
        public static var fields: OpenAI.Choices<Self> {
            .init(
                read: { (node: Form.Node) throws(Form.Error) in
                    if let value = OpenAI.read(String.fields, node) { return .auto(value) }
                    if let value = OpenAI.read(OpenAI.API.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy.VadConfig.fields, node) { return .vadConfig(value) }
                    throw .shape(path: [], expected: "one of 2 forms")
                },
                write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                    switch value {
                    case .auto(let value): try String.fields.serialize(value, into: &node)
                    case .vadConfig(let value): try OpenAI.API.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy.VadConfig.fields.serialize(value, into: &node)
                    }
                }
            )
        }
    }
}
