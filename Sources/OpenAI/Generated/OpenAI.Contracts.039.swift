public import HTTP
public import HTTP_Router_Stream
public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Images {
    public struct Edits: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Images {
    public var edits: OpenAI.Path.Images.Edits { .init(contract: contract) }
}

extension OpenAI.Path.Images.Edits {
    public func create(
        prompt: String,
        frameCount: Int64? = nil,
        frameDurationMs: Int64? = nil,
        complexity: OpenAIContracts3.Images.Edits.Request.Create.Complexity? = nil,
        model: OpenAIContracts3.Images.Edits.Request.Create.Model? = nil,
        images: [OpenAI.ImageRefParam]? = nil,
        previousRequestId: String? = nil,
        store: Bool? = nil,
        encryptedEditState: String? = nil,
        mask: OpenAI.ImageRefParam? = nil,
        markup: OpenAI.ImageRefParam? = nil,
        n: Int64? = nil,
        quality: OpenAIContracts3.Images.Edits.Request.Create.Quality? = nil,
        inputFidelity: OpenAIContracts3.Images.Edits.Request.Create.InputFidelity? = nil,
        size: OpenAIContracts3.Images.Edits.Request.Create.Size? = nil,
        safetyIdentifier: String? = nil,
        user: String? = nil,
        outputFormat: OpenAIContracts3.Images.Edits.Request.Create.OutputFormat? = nil,
        svg: OpenAI.SvgParam? = nil,
        outputCompression: Int64? = nil,
        moderation: OpenAIContracts3.Images.Edits.Request.Create.Moderation? = nil,
        background: OpenAIContracts3.Images.Edits.Request.Create.Background? = nil,
        partialImages: Int64? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ImagesResponse {
        try await self.contract.images.edits.create(
            OpenAIContracts3.Images.Edits.Request.Create(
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
                partialImages: partialImages
            )
        )
    }

    public func createStream(
        prompt: String,
        frameCount: Int64? = nil,
        frameDurationMs: Int64? = nil,
        complexity: OpenAIContracts3.Images.Edits.Request.Create.Complexity? = nil,
        model: OpenAIContracts3.Images.Edits.Request.Create.Model? = nil,
        images: [OpenAI.ImageRefParam]? = nil,
        previousRequestId: String? = nil,
        store: Bool? = nil,
        encryptedEditState: String? = nil,
        mask: OpenAI.ImageRefParam? = nil,
        markup: OpenAI.ImageRefParam? = nil,
        n: Int64? = nil,
        quality: OpenAIContracts3.Images.Edits.Request.Create.Quality? = nil,
        inputFidelity: OpenAIContracts3.Images.Edits.Request.Create.InputFidelity? = nil,
        size: OpenAIContracts3.Images.Edits.Request.Create.Size? = nil,
        safetyIdentifier: String? = nil,
        user: String? = nil,
        outputFormat: OpenAIContracts3.Images.Edits.Request.Create.OutputFormat? = nil,
        svg: OpenAI.SvgParam? = nil,
        outputCompression: Int64? = nil,
        moderation: OpenAIContracts3.Images.Edits.Request.Create.Moderation? = nil,
        background: OpenAIContracts3.Images.Edits.Request.Create.Background? = nil,
        partialImages: Int64? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.ImageEditStreamEvent, OpenAI.Failure> {
        try await self.contract.images.edits.createStream(
            OpenAIContracts3.Images.Edits.Request.Create(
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
                partialImages: partialImages
            )
        )
    }
}
