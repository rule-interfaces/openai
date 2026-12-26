public import Byte
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAIContracts2.Audio {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Speech: Speech.Interface, Sendable {
        public protocol Interface {
            func createStream(_ request: OpenAIContracts2.Audio.Speech.Request.Create) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.CreateSpeechResponseStreamEvent, OpenAI.Failure>
            func create(_ request: OpenAIContracts2.Audio.Speech.Request.Create) async throws(OpenAI.Failure) -> HTTP.Reply.Message<OpenAIContracts2.Audio.Speech.Reply.CreateHeaders, [Byte]>
        }
    }
}

extension OpenAIContracts2.Audio.Speech: HTTP.Interface {}

extension OpenAIContracts2.Audio.Speech.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio/speech"
        HTTP.Body.json(OpenAIContracts2.Audio.Speech.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, OpenAIContracts2.Audio.Speech.Reply.CreateHeaders>, HTTP.Reply.Octets>, OpenAI.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(OpenAIContracts2.Audio.Speech.Reply.CreateHeaders.self), HTTP.Reply.Octets()), or: OpenAI.Failure.refusal)
    }
}

extension OpenAIContracts2.Audio.Speech.CreateStream: HTTP.Streaming {
    public typealias Part = OpenAI.CreateSpeechResponseStreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio/speech"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(OpenAIContracts2.Audio.Speech.Request.Create.self, marking: "stream_format", as: "sse")
    }

    public static var stream: HTTP.Reply.Stream { .init(.events, end: .part("type", ["speech.audio.done"])) }
}

extension OpenAIContracts2.Audio.Speech {
    public enum Request {}
}

extension OpenAIContracts2.Audio.Speech.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var model: OpenAIContracts2.Audio.Speech.Request.Create.Model
        public var input: String
        public var voice: OpenAIContracts2.Audio.Speech.Request.Create.Voice
        public var instructions: String?
        public var responseFormat: OpenAIContracts2.Audio.Speech.Request.Create.ResponseFormat?
        public var speed: Double?

        public init(
            model: OpenAIContracts2.Audio.Speech.Request.Create.Model,
            input: String,
            voice: OpenAIContracts2.Audio.Speech.Request.Create.Voice,
            instructions: String? = nil,
            responseFormat: OpenAIContracts2.Audio.Speech.Request.Create.ResponseFormat? = nil,
            speed: Double? = nil
        ) {
            self.model = model
            self.input = input
            self.voice = voice
            self.instructions = instructions
            self.responseFormat = responseFormat
            self.speed = speed
        }
    }
}

extension OpenAIContracts2.Audio.Speech {
    public enum Reply {}
}

extension OpenAIContracts2.Audio.Speech.Reply {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var transferEncoding: String?

        public init(transferEncoding: String? = nil) {
            self.transferEncoding = transferEncoding
        }
    }
}

extension OpenAIContracts2.Audio.Speech.Request.Create.Model.Choice {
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

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ttsminusOne: "tts-1"
        case .ttsminusOneHd: "tts-1-hd"
        case .gpt4OMiniTts: "gpt-4o-mini-tts"
        case .gpt4OMiniTts2025MinusOne2minusOne5: "gpt-4o-mini-tts-2025-12-15"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Audio.Speech.Request.Create.Model {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString && [.string("tts-1"), .string("tts-1-hd"), .string("gpt-4o-mini-tts"), .string("gpt-4o-mini-tts-2025-12-15")].contains(json) {
                    return .choice(try OpenAIContracts2.Audio.Speech.Request.Create.Model.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAIContracts2.Audio.Speech.Request.Create.Model.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Audio.Speech.Request.Create.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ttsminusOne
        case ttsminusOneHd
        case gpt4OMiniTts
        case gpt4OMiniTts2025MinusOne2minusOne5
        case other(String)
    }
}

extension OpenAIContracts2.Audio.Speech.Request.Create.Voice.AnyValue.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fable": .fable
            case "onyx": .onyx
            case "nova": .nova
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fable: "fable"
        case .onyx: "onyx"
        case .nova: "nova"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Audio.Speech.Request.Create.Voice.AnyValue {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if true { return .any(try OpenAI.VoiceIdsShared.coder.parse(json: json)) }
                if json.isString && [.string("fable"), .string("onyx"), .string("nova")].contains(json) {
                    return .choice(try OpenAIContracts2.Audio.Speech.Request.Create.Voice.AnyValue.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try OpenAI.VoiceIdsShared.coder.json(value)
                case .choice(let value): try OpenAIContracts2.Audio.Speech.Request.Create.Voice.AnyValue.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Audio.Speech.Request.Create.Voice.AnyValue {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fable
        case onyx
        case nova
        case other(String)
    }
}

extension OpenAIContracts2.Audio.Speech.Request.Create.Voice {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["id"]) { return .object(try OpenAIContracts2.Audio.Speech.Request.Create.Voice.Object.coder.parse(json: json)) }
                if true { return .any(try OpenAIContracts2.Audio.Speech.Request.Create.Voice.AnyValue.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try OpenAIContracts2.Audio.Speech.Request.Create.Voice.AnyValue.coder.json(value)
                case .object(let value): try OpenAIContracts2.Audio.Speech.Request.Create.Voice.Object.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Audio.Speech.Request.Create.Voice {
    public enum AnyValue: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAI.VoiceIdsShared)
        indirect case choice(OpenAIContracts2.Audio.Speech.Request.Create.Voice.AnyValue.Choice)
        case other(JSON)
    }
}

extension OpenAIContracts2.Audio.Speech.Request.Create.Voice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension OpenAIContracts2.Audio.Speech.Request.Create.ResponseFormat {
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

    public var rawValue: String { description }

    public var description: String {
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

extension OpenAIContracts2.Audio.Speech.Request.Create {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAIContracts2.Audio.Speech.Request.Create.Model.Choice)
        case other(JSON)
    }
}

extension OpenAIContracts2.Audio.Speech.Request.Create {
    public enum Voice: Hashable, Sendable, JSON.Coded {
        indirect case any(OpenAIContracts2.Audio.Speech.Request.Create.Voice.AnyValue)
        indirect case object(OpenAIContracts2.Audio.Speech.Request.Create.Voice.Object)
        case other(JSON)
    }
}

extension OpenAIContracts2.Audio.Speech.Request.Create {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mp3
        case opus
        case aac
        case flac
        case wav
        case pcm
        case other(String)
    }
}

extension OpenAIContracts2.Audio.Speech.Reply.CreateHeaders {
    public static var names: [String] { ["Transfer-Encoding"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(transferEncoding: values.transferEncoding)
    }

    public var values: Values { .init(transferEncoding: transferEncoding) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension OpenAIContracts2.Audio.Speech.Reply.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Transfer-Encoding")
        public var transferEncoding: String?

        public init(transferEncoding: String? = nil) {
            self.transferEncoding = transferEncoding
        }
    }
}
