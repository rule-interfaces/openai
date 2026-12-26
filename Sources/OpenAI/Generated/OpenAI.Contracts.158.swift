public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

extension OpenAI.Path.Videos {
    public struct Extensions: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Videos {
    public var extensions: OpenAI.Path.Videos.Extensions { .init(contract: contract) }
}

extension OpenAI.Path.Videos.Extensions {
    public func create(
        video: OpenAI.VideoReferenceInputParam,
        prompt: String,
        seconds: OpenAIContracts4.Videos.Extensions.Request.Create.Seconds
    ) async throws(OpenAI.Failure) -> OpenAI.VideoResource {
        try await self.contract.videos.extensions.create(OpenAIContracts4.Videos.Extensions.Request.Create(video: video, prompt: prompt, seconds: seconds))
    }
}
