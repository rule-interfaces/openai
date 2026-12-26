import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Audio {
    public struct Voice: Sendable {
        package let contract: OpenAIContracts.API
        package let voiceId: String
    }
}

extension OpenAI.Path.Audio {
    public func voice(_ voiceId: String) -> OpenAI.Path.Audio.Voice { .init(contract: contract, voiceId: voiceId) }
}

extension OpenAI.Path.Audio.Voice {
    public func delete() async throws(OpenAI.Failure) -> OpenAI.VoiceDeletedResource { try await self.contract.audio.voices.delete(voiceId: self.voiceId) }
}
