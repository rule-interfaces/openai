public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Realtime: Realtime.Interface, Sendable {
        public protocol Interface {
            var calls: OpenAIContracts3.Realtime.Calls { get }
            var clientSecrets: OpenAIContracts3.Realtime.ClientSecrets { get }
            var sessions: OpenAIContracts3.Realtime.Sessions { get }
            var transcriptionSessions: OpenAIContracts3.Realtime.TranscriptionSessions { get }
            var translations: OpenAIContracts3.Realtime.Translations { get }
        }
    }
}

extension OpenAIContracts3.Realtime: HTTP.Interface {}
