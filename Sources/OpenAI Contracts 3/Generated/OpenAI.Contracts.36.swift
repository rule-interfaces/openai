public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts3.Realtime {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Translations: Translations.Interface, Sendable {
        public protocol Interface {
            var clientSecrets: OpenAIContracts3.Realtime.Translations.ClientSecrets { get }
        }
    }
}

extension OpenAIContracts3.Realtime.Translations: HTTP.Interface {}
