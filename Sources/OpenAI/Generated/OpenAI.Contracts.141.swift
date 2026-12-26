public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_4

extension OpenAI.Path.Realtime {
    public struct TranscriptionSessions: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Realtime {
    public var transcriptionSessions: OpenAI.Path.Realtime.TranscriptionSessions { .init(contract: contract) }
}

extension OpenAI.Path.Realtime.TranscriptionSessions {
    public func create(
        turnDetection: OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create.TurnDetection? = nil,
        inputAudioNoiseReduction: OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create.InputAudioNoiseReduction? = nil,
        inputAudioFormat: OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create.InputAudioFormat? = nil,
        inputAudioTranscription: OpenAI.AudioTranscription? = nil,
        include: [String]? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.RealtimeTranscriptionSessionCreateResponse {
        try await self.contract.realtime.transcriptionSessions.create(
            OpenAIContracts3.Realtime.TranscriptionSessions.Request.Create(
                turnDetection: turnDetection,
                inputAudioNoiseReduction: inputAudioNoiseReduction,
                inputAudioFormat: inputAudioFormat,
                inputAudioTranscription: inputAudioTranscription,
                include: include
            )
        )
    }
}
