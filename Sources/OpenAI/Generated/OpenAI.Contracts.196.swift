public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension OpenAI.Path {
    public struct Videos: Sendable {
        let contract: OpenAI.API
        public var characters: OpenAI.Path.Videos.Characters { .init(contract: contract) }
        public var edits: OpenAI.Path.Videos.Edits { .init(contract: contract) }
        public var extensions: OpenAI.Path.Videos.Extensions { .init(contract: contract) }
        public func character(_ characterId: String) -> OpenAI.Path.Videos.Character { .init(contract: contract, characterId: characterId) }
        public func list(limit: Int64? = nil, order: OpenAI.API.Videos.Request.ListQuery.Order? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.VideoListResource {
            try await self.contract.videos.list(OpenAI.API.Videos.Request.ListQuery(limit: limit, order: order, after: after))
        }
        public func create(
            prompt: String,
            model: OpenAI.VideoModel? = nil,
            inputReference: OpenAI.ImageRefParam2? = nil,
            seconds: OpenAI.API.Videos.Request.Create.Seconds? = nil,
            size: OpenAI.API.Videos.Request.Create.Size? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.VideoResource {
            try await self.contract.videos.create(OpenAI.API.Videos.Request.Create(prompt: prompt, model: model, inputReference: inputReference, seconds: seconds, size: size))
        }

        public struct Characters: Sendable {
            let contract: OpenAI.API
            public func create(video: HTTP.Body.Multipart.File, name: String) async throws(OpenAI.Failure) -> OpenAI.VideoCharacterResource {
                try await self.contract.videos.characters.create(OpenAI.API.Videos.Characters.Request.Create(video: video, name: name))
            }
        }

        public struct Edits: Sendable {
            let contract: OpenAI.API
            public func create(video: OpenAI.VideoReferenceInputParam, prompt: String) async throws(OpenAI.Failure) -> OpenAI.VideoResource {
                try await self.contract.videos.edits.create(OpenAI.API.Videos.Edits.Request.Create(video: video, prompt: prompt))
            }
        }

        public struct Extensions: Sendable {
            let contract: OpenAI.API
            public func create(
                video: OpenAI.VideoReferenceInputParam,
                prompt: String,
                seconds: OpenAI.API.Videos.Extensions.Request.Create.Seconds
            ) async throws(OpenAI.Failure) -> OpenAI.VideoResource {
                try await self.contract.videos.extensions.create(OpenAI.API.Videos.Extensions.Request.Create(video: video, prompt: prompt, seconds: seconds))
            }
        }

        public struct Character: Sendable {
            let contract: OpenAI.API
            let characterId: String
            public func get() async throws(OpenAI.Failure) -> OpenAI.VideoCharacterResource { try await self.contract.videos.characters.get(characterId: self.characterId) }
        }
    }
}
