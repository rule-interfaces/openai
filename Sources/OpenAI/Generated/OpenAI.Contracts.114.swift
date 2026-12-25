public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAI.API.Realtime {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Translations: Translations.Interface, Sendable {
        public protocol Interface {
            var clientSecrets: OpenAI.API.Realtime.Translations.ClientSecrets { get }
        }
    }
}

extension OpenAI.API.Realtime.Translations: HTTP.Interface {}

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Realtime: Realtime.Interface, Sendable {
        public protocol Interface {
            var calls: OpenAI.API.Realtime.Calls { get }
            var clientSecrets: OpenAI.API.Realtime.ClientSecrets { get }
            var sessions: OpenAI.API.Realtime.Sessions { get }
            var transcriptionSessions: OpenAI.API.Realtime.TranscriptionSessions { get }
            var translations: OpenAI.API.Realtime.Translations { get }
        }
    }
}

extension OpenAI.API.Realtime: HTTP.Interface {}
