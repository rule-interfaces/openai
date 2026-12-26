public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Audio {
    public struct Voices: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Audio {
    public var voices: OpenAI.Path.Audio.Voices { .init(contract: contract) }
}

extension OpenAI.Path.Audio.Voices {
    public func create(name: String, prompt: String, scriptHint: String? = nil, model: OpenAIContracts2.Audio.Voices.Request.Create.Model? = nil) async throws(OpenAI.Failure) -> OpenAI.VoiceResource {
        try await self.contract.audio.voices.create(OpenAIContracts2.Audio.Voices.Request.Create(name: name, prompt: prompt, scriptHint: scriptHint, model: model))
    }
}
