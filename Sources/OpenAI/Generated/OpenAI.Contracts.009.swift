public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Stream
public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Audio {
    public struct Transcriptions: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Audio {
    public var transcriptions: OpenAI.Path.Audio.Transcriptions { .init(contract: contract) }
}

extension OpenAI.Path.Audio.Transcriptions {
    public func create(
        file: HTTP.Body.Multipart.File,
        model: String,
        language: String? = nil,
        languages: [String]? = nil,
        keywords: [String]? = nil,
        prompt: String? = nil,
        responseFormat: OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.ResponseFormat? = nil,
        temperature: Double? = nil,
        include: [String]? = nil,
        timestampGranularities: [OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.TimestampGranularities]? = nil,
        chunkingStrategy: OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy? = nil,
        knownSpeakerNames: [String]? = nil,
        knownSpeakerReferences: [String]? = nil
    ) async throws(OpenAI.Failure) -> OpenAIContracts2.Audio.Transcriptions.Reply.Create {
        try await self.contract.audio.transcriptions.create(
            OpenAIContracts2.Audio.Transcriptions.Request.Create(
                file: file,
                model: model,
                language: language,
                languages: languages,
                keywords: keywords,
                prompt: prompt,
                responseFormat: responseFormat,
                temperature: temperature,
                include: include,
                timestampGranularities: timestampGranularities,
                chunkingStrategy: chunkingStrategy,
                knownSpeakerNames: knownSpeakerNames,
                knownSpeakerReferences: knownSpeakerReferences
            )
        )
    }

    public func createStream(
        file: HTTP.Body.Multipart.File,
        model: String,
        language: String? = nil,
        languages: [String]? = nil,
        keywords: [String]? = nil,
        prompt: String? = nil,
        responseFormat: OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.ResponseFormat? = nil,
        temperature: Double? = nil,
        include: [String]? = nil,
        timestampGranularities: [OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.TimestampGranularities]? = nil,
        chunkingStrategy: OpenAIContracts2.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy? = nil,
        knownSpeakerNames: [String]? = nil,
        knownSpeakerReferences: [String]? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.CreateTranscriptionResponseStreamEvent, OpenAI.Failure> {
        try await self.contract.audio.transcriptions.createStream(
            OpenAIContracts2.Audio.Transcriptions.Request.Create(
                file: file,
                model: model,
                language: language,
                languages: languages,
                keywords: keywords,
                prompt: prompt,
                responseFormat: responseFormat,
                temperature: temperature,
                include: include,
                timestampGranularities: timestampGranularities,
                chunkingStrategy: chunkingStrategy,
                knownSpeakerNames: knownSpeakerNames,
                knownSpeakerReferences: knownSpeakerReferences
            )
        )
    }
}
