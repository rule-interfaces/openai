public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAIContracts2.Audio {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transcriptions: Transcriptions.Interface, Sendable {
        public protocol Interface {
            func createStream(
                _ request: OpenAIContracts2.Audio.Transcriptions.Request.Create
            ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.CreateTranscriptionResponseStreamEvent, OpenAI.Failure>
            func create(_ request: OpenAIContracts2.Audio.Transcriptions.Request.Create) async throws(OpenAI.Failure) -> OpenAIContracts2.Audio.Transcriptions.Reply.Create
        }
    }
}

extension OpenAIContracts2.Audio.Transcriptions: HTTP.Interface {}

extension OpenAIContracts2.Audio.Transcriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio/transcriptions"
        HTTP.Body.multipart(OpenAIContracts2.Audio.Transcriptions.Request.Create.self, marking: "stream", as: "false")
    }
}

extension OpenAIContracts2.Audio.Transcriptions.CreateStream: HTTP.Streaming {
    public typealias Part = OpenAI.CreateTranscriptionResponseStreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio/transcriptions"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.multipart(OpenAIContracts2.Audio.Transcriptions.Request.Create.self, marking: "stream", as: "true")
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("type", ["transcript.text.done"])) }
}

extension OpenAIContracts2.Audio.Transcriptions {
    public enum Request {}
}

extension OpenAIContracts2.Audio.Transcriptions.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var model: String
        public var language: String?
        public var languages: [String]?
        public var keywords: [String]?
        public var prompt: String?
        public var responseFormat: OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.ResponseFormat?
        public var temperature: Double?
        public var include: [String]?
        public var timestampGranularities: [OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.TimestampGranularities]?
        public var chunkingStrategy: OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy?
        public var knownSpeakerNames: [String]?
        public var knownSpeakerReferences: [String]?

        public init(
            file: HTTP.Body.Multipart.File,
            model: String,
            language: String? = nil,
            languages: [String]? = nil,
            keywords: [String]? = nil,
            prompt: String? = nil,
            responseFormat: OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.ResponseFormat? = nil,
            temperature: Double? = nil,
            include: [String]? = nil,
            timestampGranularities: [OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.TimestampGranularities]? = nil,
            chunkingStrategy: OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy? = nil,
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
            self.chunkingStrategy = chunkingStrategy
            self.knownSpeakerNames = knownSpeakerNames
            self.knownSpeakerReferences = knownSpeakerReferences
        }
    }
}

extension OpenAIContracts2.Audio.Transcriptions {
    public enum Reply {}
}

extension OpenAIContracts2.Audio.Transcriptions.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case createTranscriptionResponseJson(OpenAI.CreateTranscriptionResponseJson)
        indirect case createTranscriptionResponseDiarizedJson(OpenAI.CreateTranscriptionResponseDiarizedJson)
        indirect case createTranscriptionResponseVerboseJson(OpenAI.CreateTranscriptionResponseVerboseJson)
        case other(JSON)
    }
}

extension OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.ResponseFormat {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.TimestampGranularities {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy {
    public static var fields: OpenAI.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = OpenAI.read(String.fields, node) { return .auto(value) }
                if let value = OpenAI.read(OpenAI.VadConfigForm.fields, node) { return .vadConfig(value) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .auto(let value): try String.fields.serialize(value, into: &node)
                case .vadConfig(let value): try OpenAI.VadConfigForm.fields.serialize(value, into: &node)
                }
            }
        )
    }
}

extension OpenAIContracts2.Audio.Transcriptions.Request.Create.Values {
    public enum ResponseFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json
        case text
        case srt
        case verboseJson = "verbose_json"
        case vtt
        case diarizedJson = "diarized_json"
    }
}

extension OpenAIContracts2.Audio.Transcriptions.Request.Create.Values {
    public enum TimestampGranularities: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case word
        case segment
    }
}

extension OpenAIContracts2.Audio.Transcriptions.Request.Create.Values {
    public indirect enum ChunkingStrategy: Hashable, Sendable, Form.Coded {
        case auto(String)
        case vadConfig(OpenAI.VadConfigForm)
    }
}

extension OpenAIContracts2.Audio.Transcriptions.Request.Create {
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
}

extension OpenAIContracts2.Audio.Transcriptions.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var model: String
        public var language: String?
        public var languages: [String]?
        public var keywords: [String]?
        public var prompt: String?
        public var responseFormat: OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.ResponseFormat?
        public var temperature: Double?
        public var include: [String]?
        public var timestampGranularities: [OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.TimestampGranularities]?
        public var chunkingStrategy: OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy?
        public var knownSpeakerNames: [String]?
        public var knownSpeakerReferences: [String]?

        public init(
            model: String,
            language: String? = nil,
            languages: [String]? = nil,
            keywords: [String]? = nil,
            prompt: String? = nil,
            responseFormat: OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.ResponseFormat? = nil,
            temperature: Double? = nil,
            include: [String]? = nil,
            timestampGranularities: [OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.TimestampGranularities]? = nil,
            chunkingStrategy: OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy? = nil,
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
            self.chunkingStrategy = chunkingStrategy
            self.knownSpeakerNames = knownSpeakerNames
            self.knownSpeakerReferences = knownSpeakerReferences
        }
    }
}

extension OpenAIContracts2.Audio.Transcriptions.Reply.Create {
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
