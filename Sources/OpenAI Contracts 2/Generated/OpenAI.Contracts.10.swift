public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAIContracts2.Audio {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Voices: Voices.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts2.Audio.Voices.Request.Create) async throws(OpenAI.Failure) -> OpenAI.VoiceResource
            func delete(voiceId: String) async throws(OpenAI.Failure) -> OpenAI.VoiceDeletedResource
        }
    }
}

extension OpenAIContracts2.Audio.Voices: HTTP.Interface {}

extension OpenAIContracts2.Audio.Voices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio/voices"
        HTTP.Body.json(OpenAIContracts2.Audio.Voices.Request.Create.self)
    }
}

extension OpenAIContracts2.Audio.Voices.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/audio/voices"
        \.voiceId
    }
}

extension OpenAIContracts2.Audio.Voices {
    public enum Request {}
}

extension OpenAIContracts2.Audio.Voices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let type: OpenAIContracts2.Audio.Voices.Request.Create.TypeValue
        public var name: String
        public var prompt: String
        public var scriptHint: String?
        public var model: OpenAIContracts2.Audio.Voices.Request.Create.Model?

        public init(name: String, prompt: String, scriptHint: String? = nil, model: OpenAIContracts2.Audio.Voices.Request.Create.Model? = nil) {
            self.name = name
            self.prompt = prompt
            self.scriptHint = scriptHint
            self.model = model
            self.type = .prompt
        }

        private init(type: OpenAIContracts2.Audio.Voices.Request.Create.TypeValue, name: String, prompt: String, scriptHint: String?, model: OpenAIContracts2.Audio.Voices.Request.Create.Model?) {
            self.type = type
            self.name = name
            self.prompt = prompt
            self.scriptHint = scriptHint
            self.model = model
        }
    }
}

extension OpenAIContracts2.Audio.Voices.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Audio.Voices.Request.Create.Model.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "2026-10-08": ._2026MinusOne008
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case ._2026MinusOne008: "2026-10-08"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts2.Audio.Voices.Request.Create.Model {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString && [.string("auto"), .string("2026-10-08")].contains(json) { return .choice(try OpenAIContracts2.Audio.Voices.Request.Create.Model.Choice.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAIContracts2.Audio.Voices.Request.Create.Model.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts2.Audio.Voices.Request.Create.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case _2026MinusOne008
        case other(String)
    }
}

extension OpenAIContracts2.Audio.Voices.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prompt
    }
}

extension OpenAIContracts2.Audio.Voices.Request.Create {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAIContracts2.Audio.Voices.Request.Create.Model.Choice)
        case other(JSON)
    }
}
