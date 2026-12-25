public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Audio {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VoiceConsents: VoiceConsents.Interface, Sendable {
        public protocol Interface {
            func list(_ query: OpenAI.API.Audio.VoiceConsents.Request.ListQuery) async throws(OpenAI.Failure) -> OpenAI.VoiceConsentListResource
            func create(_ request: OpenAI.API.Audio.VoiceConsents.Request.Create) async throws(OpenAI.Failure) -> OpenAI.VoiceConsentResource
            func get(consentId: String) async throws(OpenAI.Failure) -> OpenAI.VoiceConsentResource
            func update(consentId: String, _ request: OpenAI.API.Audio.VoiceConsents.Request.Update) async throws(OpenAI.Failure) -> OpenAI.VoiceConsentResource
            func delete(consentId: String) async throws(OpenAI.Failure) -> OpenAI.VoiceConsentDeletedResource
        }
    }
}

extension OpenAI.API.Audio.VoiceConsents: HTTP.Interface {}

extension OpenAI.API.Audio.VoiceConsents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/audio/voice_consents"
        HTTP.Query.form(OpenAI.API.Audio.VoiceConsents.Request.ListQuery.self)
    }
}

extension OpenAI.API.Audio.VoiceConsents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio/voice_consents"
        HTTP.Body.multipart(OpenAI.API.Audio.VoiceConsents.Request.Create.self)
    }
}

extension OpenAI.API.Audio.VoiceConsents.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/audio/voice_consents"
        \.consentId
    }
}

extension OpenAI.API.Audio.VoiceConsents.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/audio/voice_consents"
        \.consentId
        HTTP.Body.json(OpenAI.API.Audio.VoiceConsents.Request.Update.self)
    }
}

extension OpenAI.API.Audio.VoiceConsents.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/audio/voice_consents"
        \.consentId
    }
}

extension OpenAI.API.Audio.VoiceConsents {
    public enum Request {}
}

extension OpenAI.API.Audio.VoiceConsents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var after: String?
        public var limit: Int64?

        public init(after: String? = nil, limit: Int64? = nil) {
            self.after = after
            self.limit = limit
        }
    }
}

extension OpenAI.API.Audio.VoiceConsents.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var recording: HTTP.Body.Multipart.File
        public var name: String
        public var language: String

        public init(recording: HTTP.Body.Multipart.File, name: String, language: String) {
            self.recording = recording
            self.name = name
            self.language = language
        }

        public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
            guard let recording = files["recording"]?.first else { return nil }
            self.init(recording: recording, name: values.name, language: values.language)
        }

        public var values: Values { .init(name: name, language: language) }

        public var files: [String: [HTTP.Body.Multipart.File]] {
            var parts: [String: [HTTP.Body.Multipart.File]] = [:]
            parts["recording"] = [recording]
            return parts
        }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            public var name: String
            public var language: String

            public init(name: String, language: String) {
                self.name = name
                self.language = language
            }
        }
    }
}

extension OpenAI.API.Audio.VoiceConsents.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}
