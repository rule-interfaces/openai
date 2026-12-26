import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Audio {
    public struct Consent: Sendable {
        package let contract: OpenAIContracts.API
        package let consentId: String
    }
}

extension OpenAI.Path.Audio {
    public func consent(_ consentId: String) -> OpenAI.Path.Audio.Consent { .init(contract: contract, consentId: consentId) }
}

extension OpenAI.Path.Audio.Consent {
    public func get() async throws(OpenAI.Failure) -> OpenAI.VoiceConsentResource { try await self.contract.audio.voiceConsents.get(consentId: self.consentId) }

    public func update(name: String) async throws(OpenAI.Failure) -> OpenAI.VoiceConsentResource {
        try await self.contract.audio.voiceConsents.update(consentId: self.consentId, OpenAIContracts2.Audio.VoiceConsents.Request.Update(name: name))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.VoiceConsentDeletedResource { try await self.contract.audio.voiceConsents.delete(consentId: self.consentId) }
}
