public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Audio: Audio.Interface, Sendable {
        public protocol Interface {
            var speech: OpenAI.API.Audio.Speech { get }
            var transcriptions: OpenAI.API.Audio.Transcriptions { get }
            var translations: OpenAI.API.Audio.Translations { get }
            var voiceConsents: OpenAI.API.Audio.VoiceConsents { get }
            var voices: OpenAI.API.Audio.Voices { get }
        }
    }
}

extension OpenAI.API.Audio: HTTP.Interface {}
