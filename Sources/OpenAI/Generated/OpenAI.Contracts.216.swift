extension OpenAI.Path {
    public struct Video: Sendable {
        let contract: OpenAI.API
        let videoId: String
        public var content: OpenAI.Path.Video.Content { .init(contract: contract, videoId: videoId) }
        public func get() async throws(OpenAI.Failure) -> OpenAI.VideoResource { try await self.contract.videos.get(videoId: self.videoId) }
        public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedVideoResource { try await self.contract.videos.delete(videoId: self.videoId) }
        public func remix(prompt: String) async throws(OpenAI.Failure) -> OpenAI.VideoResource {
            try await self.contract.videos.remix(videoId: self.videoId, OpenAI.API.Videos.Request.Remix(prompt: prompt))
        }

        public struct Content: Sendable {
            let contract: OpenAI.API
            let videoId: String
            public func get(variant: OpenAI.API.Videos.Content.Request.GetQuery.Variant? = nil) async throws(OpenAI.Failure) -> String {
                try await self.contract.videos.content.get(videoId: self.videoId, OpenAI.API.Videos.Content.Request.GetQuery(variant: variant))
            }
        }
    }
}
