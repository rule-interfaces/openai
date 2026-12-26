public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audio: Audio.Interface, Sendable {
        public protocol Interface {
            var speech: OpenAIContracts2.Audio.Speech { get }
            var transcriptions: OpenAIContracts2.Audio.Transcriptions { get }
            var translations: OpenAIContracts2.Audio.Translations { get }
            var voiceConsents: OpenAIContracts2.Audio.VoiceConsents { get }
            var voices: OpenAIContracts2.Audio.Voices { get }
        }
    }
}

extension OpenAIContracts2.Audio: HTTP.Interface {}
