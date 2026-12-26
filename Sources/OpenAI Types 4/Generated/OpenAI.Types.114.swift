public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveMediaSessionAudioParam: Hashable, Sendable, JSON.Coded {
        public var output: OpenAI.LiveInitialSessionAudioOutputParam?

        public init(output: OpenAI.LiveInitialSessionAudioOutputParam? = nil) {
            self.output = output
        }
    }
}
