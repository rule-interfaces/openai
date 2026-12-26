import OpenAI_Contracts_4
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_5

extension OpenAI.Path {
    public struct Video: Sendable {
        package let contract: OpenAIContracts.API
        package let videoId: String
    }
}

extension OpenAI.Path {
    public func video(_ videoId: String) -> OpenAI.Path.Video { .init(contract: contract, videoId: videoId) }
}

extension OpenAI.Path.Video {
    public func get() async throws(OpenAI.Failure) -> OpenAI.VideoResource { try await self.contract.videos.get(videoId: self.videoId) }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedVideoResource { try await self.contract.videos.delete(videoId: self.videoId) }

    public func remix(prompt: String) async throws(OpenAI.Failure) -> OpenAI.VideoResource {
        try await self.contract.videos.remix(videoId: self.videoId, OpenAIContracts4.Videos.Request.Remix(prompt: prompt))
    }
}
