public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Realtime {
    public struct Sessions: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Realtime {
    public var sessions: OpenAI.Path.Realtime.Sessions { .init(contract: contract) }
}

extension OpenAI.Path.Realtime.Sessions {
    public func create(
        clientSecret: OpenAIContracts3.Realtime.Sessions.Request.Create.ClientSecret,
        modalities: [OpenAIContracts3.Realtime.Sessions.Request.Create.Modalities]? = nil,
        instructions: String? = nil,
        voice: OpenAI.VoiceIdsOrCustomVoice? = nil,
        inputAudioFormat: String? = nil,
        outputAudioFormat: String? = nil,
        inputAudioTranscription: OpenAIContracts3.Realtime.Sessions.Request.Create.InputAudioTranscription? = nil,
        speed: Double? = nil,
        tracing: OpenAIContracts3.Realtime.Sessions.Request.Create.Tracing? = nil,
        turnDetection: OpenAIContracts3.Realtime.Sessions.Request.Create.TurnDetection? = nil,
        tools: [OpenAIContracts3.Realtime.Sessions.Request.Create.Tools]? = nil,
        toolChoice: String? = nil,
        temperature: Double? = nil,
        maxResponseOutputTokens: OpenAIContracts3.Realtime.Sessions.Request.Create.MaxResponseOutputTokens? = nil,
        truncation: OpenAI.RealtimeTruncation? = nil,
        prompt: OpenAIContracts3.Realtime.Sessions.Request.Create.Prompt? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.RealtimeSessionCreateResponse {
        try await self.contract.realtime.sessions.create(
            OpenAIContracts3.Realtime.Sessions.Request.Create(
                clientSecret: clientSecret,
                modalities: modalities,
                instructions: instructions,
                voice: voice,
                inputAudioFormat: inputAudioFormat,
                outputAudioFormat: outputAudioFormat,
                inputAudioTranscription: inputAudioTranscription,
                speed: speed,
                tracing: tracing,
                turnDetection: turnDetection,
                tools: tools,
                toolChoice: toolChoice,
                temperature: temperature,
                maxResponseOutputTokens: maxResponseOutputTokens,
                truncation: truncation,
                prompt: prompt
            )
        )
    }
}
