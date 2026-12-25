public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension OpenAI.Path {
    public struct Images: Sendable {
        let contract: OpenAI.API
        public var edits: OpenAI.Path.Images.Edits { .init(contract: contract) }
        public var generations: OpenAI.Path.Images.Generations { .init(contract: contract) }
        public var variations: OpenAI.Path.Images.Variations { .init(contract: contract) }

        public struct Edits: Sendable {
            let contract: OpenAI.API
            public func create(
                prompt: String,
                frameCount: Int64? = nil,
                frameDurationMs: Int64? = nil,
                complexity: OpenAI.API.Images.Edits.Request.Create.Complexity? = nil,
                model: OpenAI.API.Images.Edits.Request.Create.Model? = nil,
                images: [OpenAI.ImageRefParam]? = nil,
                previousRequestId: String? = nil,
                store: Bool? = nil,
                encryptedEditState: String? = nil,
                mask: OpenAI.ImageRefParam? = nil,
                markup: OpenAI.ImageRefParam? = nil,
                n: Int64? = nil,
                quality: OpenAI.API.Images.Edits.Request.Create.Quality? = nil,
                inputFidelity: OpenAI.API.Images.Edits.Request.Create.InputFidelity? = nil,
                size: OpenAI.API.Images.Edits.Request.Create.Size? = nil,
                safetyIdentifier: String? = nil,
                user: String? = nil,
                outputFormat: OpenAI.API.Images.Edits.Request.Create.OutputFormat? = nil,
                svg: OpenAI.SvgParam? = nil,
                outputCompression: Int64? = nil,
                moderation: OpenAI.API.Images.Edits.Request.Create.Moderation? = nil,
                background: OpenAI.API.Images.Edits.Request.Create.Background? = nil,
                stream: Bool? = nil,
                partialImages: Int64? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ImagesResponse {
                try await self.contract.images.edits.create(
                    OpenAI.API.Images.Edits.Request.Create(
                        prompt: prompt,
                        frameCount: frameCount,
                        frameDurationMs: frameDurationMs,
                        complexity: complexity,
                        model: model,
                        images: images,
                        previousRequestId: previousRequestId,
                        store: store,
                        encryptedEditState: encryptedEditState,
                        mask: mask,
                        markup: markup,
                        n: n,
                        quality: quality,
                        inputFidelity: inputFidelity,
                        size: size,
                        safetyIdentifier: safetyIdentifier,
                        user: user,
                        outputFormat: outputFormat,
                        svg: svg,
                        outputCompression: outputCompression,
                        moderation: moderation,
                        background: background,
                        stream: stream,
                        partialImages: partialImages
                    )
                )
            }
        }

        public struct Generations: Sendable {
            let contract: OpenAI.API
            public func create(
                prompt: String,
                model: OpenAI.API.Images.Generations.Request.Create.Model,
                frameCount: Int64? = nil,
                frameDurationMs: Int64? = nil,
                complexity: OpenAI.API.Images.Generations.Request.Create.Complexity? = nil,
                svg: OpenAI.Svg? = nil,
                n: Int64? = nil,
                quality: OpenAI.API.Images.Generations.Request.Create.Quality? = nil,
                responseFormat: OpenAI.API.Images.Generations.Request.Create.ResponseFormat? = nil,
                outputFormat: OpenAI.API.Images.Generations.Request.Create.OutputFormat? = nil,
                outputCompression: Int64? = nil,
                stream: Bool? = nil,
                partialImages: Int64? = nil,
                size: OpenAI.API.Images.Generations.Request.Create.Size? = nil,
                moderation: OpenAI.API.Images.Generations.Request.Create.Moderation? = nil,
                background: OpenAI.API.Images.Generations.Request.Create.Background? = nil,
                style: OpenAI.API.Images.Generations.Request.Create.Style? = nil,
                safetyIdentifier: String? = nil,
                user: String? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ImagesResponse {
                try await self.contract.images.generations.create(
                    OpenAI.API.Images.Generations.Request.Create(
                        prompt: prompt,
                        model: model,
                        frameCount: frameCount,
                        frameDurationMs: frameDurationMs,
                        complexity: complexity,
                        svg: svg,
                        n: n,
                        quality: quality,
                        responseFormat: responseFormat,
                        outputFormat: outputFormat,
                        outputCompression: outputCompression,
                        stream: stream,
                        partialImages: partialImages,
                        size: size,
                        moderation: moderation,
                        background: background,
                        style: style,
                        safetyIdentifier: safetyIdentifier,
                        user: user
                    )
                )
            }
        }

        public struct Variations: Sendable {
            let contract: OpenAI.API
            public func create(
                image: HTTP.Body.Multipart.File,
                model: String? = nil,
                n: Int64? = nil,
                responseFormat: OpenAI.API.Images.Variations.Request.Create.Values.ResponseFormat? = nil,
                size: OpenAI.API.Images.Variations.Request.Create.Values.Size? = nil,
                user: String? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ImagesResponse {
                try await self.contract.images.variations.create(OpenAI.API.Images.Variations.Request.Create(image: image, model: model, n: n, responseFormat: responseFormat, size: size, user: user))
            }
        }
    }
}
