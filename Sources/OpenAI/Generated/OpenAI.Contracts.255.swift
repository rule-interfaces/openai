public import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Video {
    public struct Content: Sendable {
        package let contract: OpenAIContracts.API
        package let videoId: String
    }
}

extension OpenAI.Path.Video {
    public var content: OpenAI.Path.Video.Content { .init(contract: contract, videoId: videoId) }
}

extension OpenAI.Path.Video.Content {
    public func get(variant: OpenAIContracts4.Videos.Content.Request.GetQuery.Variant? = nil) async throws(OpenAI.Failure) -> String {
        try await self.contract.videos.content.get(videoId: self.videoId, OpenAIContracts4.Videos.Content.Request.GetQuery(variant: variant))
    }
}
