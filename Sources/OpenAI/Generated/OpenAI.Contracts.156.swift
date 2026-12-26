public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Videos {
    public struct Characters: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Videos {
    public var characters: OpenAI.Path.Videos.Characters { .init(contract: contract) }
}

extension OpenAI.Path.Videos.Characters {
    public func create(video: HTTP.Body.Multipart.File, name: String) async throws(OpenAI.Failure) -> OpenAI.VideoCharacterResource {
        try await self.contract.videos.characters.create(OpenAIContracts4.Videos.Characters.Request.Create(video: video, name: name))
    }
}
