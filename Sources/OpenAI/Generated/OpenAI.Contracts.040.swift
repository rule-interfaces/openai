public import HTTP
public import HTTP_Router_Stream
public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Images {
    public struct Generations: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Images {
    public var generations: OpenAI.Path.Images.Generations { .init(contract: contract) }
}

extension OpenAI.Path.Images.Generations {
    public func create(
        prompt: String,
        model: OpenAIContracts3.Images.Generations.Request.Create.Model,
        frameCount: Int64? = nil,
        frameDurationMs: Int64? = nil,
        complexity: OpenAIContracts3.Images.Generations.Request.Create.Complexity? = nil,
        svg: OpenAI.Svg? = nil,
        n: Int64? = nil,
        quality: OpenAIContracts3.Images.Generations.Request.Create.Quality? = nil,
        responseFormat: OpenAIContracts3.Images.Generations.Request.Create.ResponseFormat? = nil,
        outputFormat: OpenAIContracts3.Images.Generations.Request.Create.OutputFormat? = nil,
        outputCompression: Int64? = nil,
        partialImages: Int64? = nil,
        size: OpenAIContracts3.Images.Generations.Request.Create.Size? = nil,
        moderation: OpenAIContracts3.Images.Generations.Request.Create.Moderation? = nil,
        background: OpenAIContracts3.Images.Generations.Request.Create.Background? = nil,
        style: OpenAIContracts3.Images.Generations.Request.Create.Style? = nil,
        safetyIdentifier: String? = nil,
        user: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ImagesResponse {
        try await self.contract.images.generations.create(
            OpenAIContracts3.Images.Generations.Request.Create(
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

    public func createStream(
        prompt: String,
        model: OpenAIContracts3.Images.Generations.Request.Create.Model,
        frameCount: Int64? = nil,
        frameDurationMs: Int64? = nil,
        complexity: OpenAIContracts3.Images.Generations.Request.Create.Complexity? = nil,
        svg: OpenAI.Svg? = nil,
        n: Int64? = nil,
        quality: OpenAIContracts3.Images.Generations.Request.Create.Quality? = nil,
        responseFormat: OpenAIContracts3.Images.Generations.Request.Create.ResponseFormat? = nil,
        outputFormat: OpenAIContracts3.Images.Generations.Request.Create.OutputFormat? = nil,
        outputCompression: Int64? = nil,
        partialImages: Int64? = nil,
        size: OpenAIContracts3.Images.Generations.Request.Create.Size? = nil,
        moderation: OpenAIContracts3.Images.Generations.Request.Create.Moderation? = nil,
        background: OpenAIContracts3.Images.Generations.Request.Create.Background? = nil,
        style: OpenAIContracts3.Images.Generations.Request.Create.Style? = nil,
        safetyIdentifier: String? = nil,
        user: String? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.ImageGenStreamEvent, OpenAI.Failure> {
        try await self.contract.images.generations.createStream(
            OpenAIContracts3.Images.Generations.Request.Create(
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
