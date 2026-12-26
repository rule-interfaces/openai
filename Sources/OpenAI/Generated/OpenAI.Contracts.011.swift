public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Audio {
    public struct VoiceConsents: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Audio {
    public var voiceConsents: OpenAI.Path.Audio.VoiceConsents { .init(contract: contract) }
}

extension OpenAI.Path.Audio.VoiceConsents {
    public func list(after: String? = nil, limit: Int64? = nil) async throws(OpenAI.Failure) -> OpenAI.VoiceConsentListResource {
        try await self.contract.audio.voiceConsents.list(OpenAIContracts2.Audio.VoiceConsents.Request.ListQuery(after: after, limit: limit))
    }

    public func create(recording: HTTP.Body.Multipart.File, name: String, language: String) async throws(OpenAI.Failure) -> OpenAI.VoiceConsentResource {
        try await self.contract.audio.voiceConsents.create(OpenAIContracts2.Audio.VoiceConsents.Request.Create(recording: recording, name: name, language: language))
    }
}
