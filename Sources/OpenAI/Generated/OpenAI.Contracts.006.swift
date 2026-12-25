public import Byte
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Audio {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Speech: Speech.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.Audio.Speech.Request.Create) async throws(OpenAI.Failure) -> [Byte]
        }
    }
}

extension OpenAI.API.Audio.Speech: HTTP.Interface {}

extension OpenAI.API.Audio.Speech.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio/speech"
        HTTP.Body.json(OpenAI.API.Audio.Speech.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, OpenAI.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: OpenAI.Failure.refusal)
    }
}

extension OpenAI.API.Audio.Speech {
    public enum Request {}
}

extension OpenAI.API.Audio.Speech.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: OpenAI.API.Audio.Speech.Request.Create.Model
        public var input: String
        public var voice: OpenAI.API.Audio.Speech.Request.Create.Voice
        public var instructions: String?
        public var responseFormat: OpenAI.API.Audio.Speech.Request.Create.ResponseFormat?
        public var speed: Double?
        public var streamFormat: OpenAI.API.Audio.Speech.Request.Create.StreamFormat?

        public init(
            model: OpenAI.API.Audio.Speech.Request.Create.Model,
            input: String,
            voice: OpenAI.API.Audio.Speech.Request.Create.Voice,
            instructions: String? = nil,
            responseFormat: OpenAI.API.Audio.Speech.Request.Create.ResponseFormat? = nil,
            speed: Double? = nil,
            streamFormat: OpenAI.API.Audio.Speech.Request.Create.StreamFormat? = nil
        ) {
            self.model = model
            self.input = input
            self.voice = voice
            self.instructions = instructions
            self.responseFormat = responseFormat
            self.speed = speed
            self.streamFormat = streamFormat
        }
    }
}

extension OpenAI.API.Audio.Speech.Request.Create.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case ttsminusOne
        case ttsminusOneHd
        case gpt4OMiniTts
        case gpt4OMiniTts2025MinusOne2minusOne5
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "tts-1": .ttsminusOne
                case "tts-1-hd": .ttsminusOneHd
                case "gpt-4o-mini-tts": .gpt4OMiniTts
                case "gpt-4o-mini-tts-2025-12-15": .gpt4OMiniTts2025MinusOne2minusOne5
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .ttsminusOne: "tts-1"
            case .ttsminusOneHd: "tts-1-hd"
            case .gpt4OMiniTts: "gpt-4o-mini-tts"
            case .gpt4OMiniTts2025MinusOne2minusOne5: "gpt-4o-mini-tts-2025-12-15"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Audio.Speech.Request.Create.Voice.AnyValue {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case fable
        case onyx
        case nova
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "fable": .fable
                case "onyx": .onyx
                case "nova": .nova
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .fable: "fable"
            case .onyx: "onyx"
            case .nova: "nova"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Audio.Speech.Request.Create.Voice {
    public enum AnyValue: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.VoiceIdsShared)
        indirect case choice(OpenAI.API.Audio.Speech.Request.Create.Voice.AnyValue.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if true { return .any(try OpenAI.VoiceIdsShared.coder.parse(json: json)) }
                    if json.isString && [.string("fable"), .string("onyx"), .string("nova")].contains(json) {
                        return .choice(try OpenAI.API.Audio.Speech.Request.Create.Voice.AnyValue.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try OpenAI.VoiceIdsShared.coder.json(value)
                    case .choice(let value): try OpenAI.API.Audio.Speech.Request.Create.Voice.AnyValue.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Audio.Speech.Request.Create.Voice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension OpenAI.API.Audio.Speech.Request.Create {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.API.Audio.Speech.Request.Create.Model.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString && [.string("tts-1"), .string("tts-1-hd"), .string("gpt-4o-mini-tts"), .string("gpt-4o-mini-tts-2025-12-15")].contains(json) {
                        return .choice(try OpenAI.API.Audio.Speech.Request.Create.Model.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.API.Audio.Speech.Request.Create.Model.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Audio.Speech.Request.Create {
    public enum Voice: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.API.Audio.Speech.Request.Create.Voice.AnyValue)
        indirect case object(OpenAI.API.Audio.Speech.Request.Create.Voice.Object)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && OpenAI.has(json, ["id"]) { return .object(try OpenAI.API.Audio.Speech.Request.Create.Voice.Object.coder.parse(json: json)) }
                    if true { return .any(try OpenAI.API.Audio.Speech.Request.Create.Voice.AnyValue.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .any(let value): try OpenAI.API.Audio.Speech.Request.Create.Voice.AnyValue.coder.json(value)
                    case .object(let value): try OpenAI.API.Audio.Speech.Request.Create.Voice.Object.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Audio.Speech.Request.Create {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case mp3
        case opus
        case aac
        case flac
        case wav
        case pcm
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "mp3": .mp3
                case "opus": .opus
                case "aac": .aac
                case "flac": .flac
                case "wav": .wav
                case "pcm": .pcm
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .mp3: "mp3"
            case .opus: "opus"
            case .aac: "aac"
            case .flac: "flac"
            case .wav: "wav"
            case .pcm: "pcm"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Audio.Speech.Request.Create {
    public enum StreamFormat: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case sse
        case audio
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "sse": .sse
                case "audio": .audio
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .sse: "sse"
            case .audio: "audio"
            case .other(let value): value
            }
        }
    }
}
