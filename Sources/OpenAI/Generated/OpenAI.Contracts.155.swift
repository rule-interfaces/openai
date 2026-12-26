public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_5

extension OpenAI.Path {
    public struct Videos: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var videos: OpenAI.Path.Videos { .init(contract: contract) }
}

extension OpenAI.Path.Videos {
    public func list(limit: Int64? = nil, order: OpenAIContracts4.Videos.Request.ListQuery.Order? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.VideoListResource {
        try await self.contract.videos.list(OpenAIContracts4.Videos.Request.ListQuery(limit: limit, order: order, after: after))
    }

    public func create(
        prompt: String,
        model: OpenAI.VideoModel? = nil,
        inputReference: OpenAI.ImageRefParam2? = nil,
        seconds: OpenAIContracts4.Videos.Request.Create.Seconds? = nil,
        size: OpenAIContracts4.Videos.Request.Create.Size? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.VideoResource {
        try await self.contract.videos.create(OpenAIContracts4.Videos.Request.Create(prompt: prompt, model: model, inputReference: inputReference, seconds: seconds, size: size))
    }
}
