import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

extension OpenAI.Path.Videos {
    public struct Edits: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Videos {
    public var edits: OpenAI.Path.Videos.Edits { .init(contract: contract) }
}

extension OpenAI.Path.Videos.Edits {
    public func create(video: OpenAI.VideoReferenceInputParam, prompt: String) async throws(OpenAI.Failure) -> OpenAI.VideoResource {
        try await self.contract.videos.edits.create(OpenAIContracts4.Videos.Edits.Request.Create(video: video, prompt: prompt))
    }
}
