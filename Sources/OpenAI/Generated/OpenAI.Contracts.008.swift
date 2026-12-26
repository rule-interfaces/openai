public import Byte
public import HTTP
public import HTTP_Router_Reply
public import HTTP_Router_Stream
public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Audio {
    public struct Speech: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Audio {
    public var speech: OpenAI.Path.Audio.Speech { .init(contract: contract) }
}

extension OpenAI.Path.Audio.Speech {
    public func create(
        model: OpenAIContracts2.Audio.Speech.Request.Create.Model,
        input: String,
        voice: OpenAIContracts2.Audio.Speech.Request.Create.Voice,
        instructions: String? = nil,
        responseFormat: OpenAIContracts2.Audio.Speech.Request.Create.ResponseFormat? = nil,
        speed: Double? = nil
    ) async throws(OpenAI.Failure) -> [Byte] {
        try await self.contract.audio.speech.create(
            OpenAIContracts2.Audio.Speech.Request.Create(model: model, input: input, voice: voice, instructions: instructions, responseFormat: responseFormat, speed: speed)
        ).body
    }

    public func createStream(
        model: OpenAIContracts2.Audio.Speech.Request.Create.Model,
        input: String,
        voice: OpenAIContracts2.Audio.Speech.Request.Create.Voice,
        instructions: String? = nil,
        responseFormat: OpenAIContracts2.Audio.Speech.Request.Create.ResponseFormat? = nil,
        speed: Double? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.CreateSpeechResponseStreamEvent, OpenAI.Failure> {
        try await self.contract.audio.speech.createStream(
            OpenAIContracts2.Audio.Speech.Request.Create(model: model, input: input, voice: voice, instructions: instructions, responseFormat: responseFormat, speed: speed)
        )
    }

    public func createReply(
        model: OpenAIContracts2.Audio.Speech.Request.Create.Model,
        input: String,
        voice: OpenAIContracts2.Audio.Speech.Request.Create.Voice,
        instructions: String? = nil,
        responseFormat: OpenAIContracts2.Audio.Speech.Request.Create.ResponseFormat? = nil,
        speed: Double? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Reply.Message<OpenAIContracts2.Audio.Speech.Reply.CreateHeaders, [Byte]> {
        try await self.contract.audio.speech.create(
            OpenAIContracts2.Audio.Speech.Request.Create(model: model, input: input, voice: voice, instructions: instructions, responseFormat: responseFormat, speed: speed)
        )
    }
}
