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
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAIContracts2.Audio {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Translations: Translations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAIContracts2.Audio.Translations.Request.Create) async throws(OpenAI.Failure) -> OpenAIContracts2.Audio.Translations.Reply.Create
        }
    }
}

extension OpenAIContracts2.Audio.Translations: HTTP.Interface {}

extension OpenAIContracts2.Audio.Translations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio/translations"
        HTTP.Body.multipart(OpenAIContracts2.Audio.Translations.Request.Create.self)
    }
}

extension OpenAIContracts2.Audio.Translations {
    public enum Request {}
}

extension OpenAIContracts2.Audio.Translations.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var model: String
        public var prompt: String?
        public var responseFormat: OpenAIContracts2.Audio.Translations.Request.Create.Values.ResponseFormat?
        public var temperature: Double?

        public init(
            file: HTTP.Body.Multipart.File,
            model: String,
            prompt: String? = nil,
            responseFormat: OpenAIContracts2.Audio.Translations.Request.Create.Values.ResponseFormat? = nil,
            temperature: Double? = nil
        ) {
            self.file = file
            self.model = model
            self.prompt = prompt
            self.responseFormat = responseFormat
            self.temperature = temperature
        }
    }
}

extension OpenAIContracts2.Audio.Translations {
    public enum Reply {}
}

extension OpenAIContracts2.Audio.Translations.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case createTranslationResponseJson(OpenAI.CreateTranslationResponseJson)
        indirect case createTranslationResponseVerboseJson(OpenAI.CreateTranslationResponseVerboseJson)
        case other(JSON)
    }
}

extension OpenAIContracts2.Audio.Translations.Request.Create.Values.ResponseFormat {
    public var description: String { rawValue }
}

extension OpenAIContracts2.Audio.Translations.Request.Create.Values {
    public enum ResponseFormat: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case json
        case text
        case srt
        case verboseJson = "verbose_json"
        case vtt
    }
}

extension OpenAIContracts2.Audio.Translations.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, model: values.model, prompt: values.prompt, responseFormat: values.responseFormat, temperature: values.temperature)
    }

    public var values: Values { .init(model: model, prompt: prompt, responseFormat: responseFormat, temperature: temperature) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension OpenAIContracts2.Audio.Translations.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var model: String
        public var prompt: String?
        public var responseFormat: OpenAIContracts2.Audio.Translations.Request.Create.Values.ResponseFormat?
        public var temperature: Double?

        public init(model: String, prompt: String? = nil, responseFormat: OpenAIContracts2.Audio.Translations.Request.Create.Values.ResponseFormat? = nil, temperature: Double? = nil) {
            self.model = model
            self.prompt = prompt
            self.responseFormat = responseFormat
            self.temperature = temperature
        }
    }
}

extension OpenAIContracts2.Audio.Translations.Reply.Create {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && OpenAI.has(json, ["language", "duration", "text"]) {
                    return .createTranslationResponseVerboseJson(try OpenAI.CreateTranslationResponseVerboseJson.coder.parse(json: json))
                }
                if json.isObject && OpenAI.has(json, ["text"]) { return .createTranslationResponseJson(try OpenAI.CreateTranslationResponseJson.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createTranslationResponseJson(let value): try OpenAI.CreateTranslationResponseJson.coder.json(value)
                case .createTranslationResponseVerboseJson(let value): try OpenAI.CreateTranslationResponseVerboseJson.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
