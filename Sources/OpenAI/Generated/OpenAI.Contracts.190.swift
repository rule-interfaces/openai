public import Byte

extension OpenAI.Path {
    public struct Realtime: Sendable {
        let contract: OpenAI.API
        public var calls: OpenAI.Path.Realtime.Calls { .init(contract: contract) }
        public var clientSecrets: OpenAI.Path.Realtime.ClientSecrets { .init(contract: contract) }
        public var sessions: OpenAI.Path.Realtime.Sessions { .init(contract: contract) }
        public var transcriptionSessions: OpenAI.Path.Realtime.TranscriptionSessions { .init(contract: contract) }
        public var translations: OpenAI.Path.Realtime.Translations { .init(contract: contract) }
        public func call(_ callId: String) -> OpenAI.Path.Realtime.Call { .init(contract: contract, callId: callId) }

        public struct Calls: Sendable {
            let contract: OpenAI.API
            public func create(sdp: String, session: OpenAI.API.Realtime.Calls.Request.Create.Values.Session? = nil) async throws(OpenAI.Failure) -> [Byte] {
                try await self.contract.realtime.calls.create(OpenAI.API.Realtime.Calls.Request.Create(sdp: sdp, session: session))
            }
        }

        public struct ClientSecrets: Sendable {
            let contract: OpenAI.API
            public func create(
                expiresAfter: OpenAI.API.Realtime.ClientSecrets.Request.Create.ExpiresAfter? = nil,
                session: OpenAI.API.Realtime.ClientSecrets.Request.Create.Session? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.RealtimeCreateClientSecretResponse {
                try await self.contract.realtime.clientSecrets.create(OpenAI.API.Realtime.ClientSecrets.Request.Create(expiresAfter: expiresAfter, session: session))
            }
        }

        public struct Sessions: Sendable {
            let contract: OpenAI.API
            public func create(
                clientSecret: OpenAI.API.Realtime.Sessions.Request.Create.ClientSecret,
                modalities: [OpenAI.API.Realtime.Sessions.Request.Create.Modalities]? = nil,
                instructions: String? = nil,
                voice: OpenAI.VoiceIdsOrCustomVoice? = nil,
                inputAudioFormat: String? = nil,
                outputAudioFormat: String? = nil,
                inputAudioTranscription: OpenAI.API.Realtime.Sessions.Request.Create.InputAudioTranscription? = nil,
                speed: Double? = nil,
                tracing: OpenAI.API.Realtime.Sessions.Request.Create.Tracing? = nil,
                turnDetection: OpenAI.API.Realtime.Sessions.Request.Create.TurnDetection? = nil,
                tools: [OpenAI.API.Realtime.Sessions.Request.Create.Tools]? = nil,
                toolChoice: String? = nil,
                temperature: Double? = nil,
                maxResponseOutputTokens: OpenAI.API.Realtime.Sessions.Request.Create.MaxResponseOutputTokens? = nil,
                truncation: OpenAI.RealtimeTruncation? = nil,
                prompt: OpenAI.API.Realtime.Sessions.Request.Create.Prompt? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.RealtimeSessionCreateResponse {
                try await self.contract.realtime.sessions.create(
                    OpenAI.API.Realtime.Sessions.Request.Create(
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

        public struct TranscriptionSessions: Sendable {
            let contract: OpenAI.API
            public func create(
                turnDetection: OpenAI.API.Realtime.TranscriptionSessions.Request.Create.TurnDetection? = nil,
                inputAudioNoiseReduction: OpenAI.API.Realtime.TranscriptionSessions.Request.Create.InputAudioNoiseReduction? = nil,
                inputAudioFormat: OpenAI.API.Realtime.TranscriptionSessions.Request.Create.InputAudioFormat? = nil,
                inputAudioTranscription: OpenAI.AudioTranscription? = nil,
                include: [String]? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.RealtimeTranscriptionSessionCreateResponse {
                try await self.contract.realtime.transcriptionSessions.create(
                    OpenAI.API.Realtime.TranscriptionSessions.Request.Create(
                        turnDetection: turnDetection,
                        inputAudioNoiseReduction: inputAudioNoiseReduction,
                        inputAudioFormat: inputAudioFormat,
                        inputAudioTranscription: inputAudioTranscription,
                        include: include
                    )
                )
            }
        }

        public struct Translations: Sendable {
            let contract: OpenAI.API
            public var clientSecrets: OpenAI.Path.Realtime.Translations.ClientSecrets { .init(contract: contract) }

            public struct ClientSecrets: Sendable {
                let contract: OpenAI.API
                public func create(
                    session: OpenAI.RealtimeTranslationSessionCreateRequest,
                    expiresAfter: OpenAI.API.Realtime.Translations.ClientSecrets.Request.Create.ExpiresAfter? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.RealtimeTranslationClientSecretCreateResponse {
                    try await self.contract.realtime.translations.clientSecrets.create(OpenAI.API.Realtime.Translations.ClientSecrets.Request.Create(session: session, expiresAfter: expiresAfter))
                }
            }
        }

        public struct Call: Sendable {
            let contract: OpenAI.API
            let callId: String
            public func accept(
                type: String,
                outputModalities: [OpenAI.API.Realtime.Calls.Request.Accept.OutputModalities]? = nil,
                model: OpenAI.API.Realtime.Calls.Request.Accept.Model? = nil,
                instructions: String? = nil,
                audio: OpenAI.API.Realtime.Calls.Request.Accept.Audio? = nil,
                include: [String]? = nil,
                tracing: OpenAI.API.Realtime.Calls.Request.Accept.Tracing? = nil,
                tools: [OpenAI.API.Realtime.Calls.Request.Accept.Tools]? = nil,
                toolChoice: OpenAI.API.Realtime.Calls.Request.Accept.ToolChoice? = nil,
                parallelToolCalls: Bool? = nil,
                reasoning: OpenAI.RealtimeReasoning? = nil,
                maxOutputTokens: OpenAI.API.Realtime.Calls.Request.Accept.MaxOutputTokens? = nil,
                truncation: OpenAI.RealtimeTruncation? = nil,
                prompt: OpenAI.API.Realtime.Calls.Request.Accept.Prompt? = nil
            ) async throws(OpenAI.Failure) {
                try await self.contract.realtime.calls.accept(
                    callId: self.callId,
                    OpenAI.API.Realtime.Calls.Request.Accept(
                        type: type,
                        outputModalities: outputModalities,
                        model: model,
                        instructions: instructions,
                        audio: audio,
                        include: include,
                        tracing: tracing,
                        tools: tools,
                        toolChoice: toolChoice,
                        parallelToolCalls: parallelToolCalls,
                        reasoning: reasoning,
                        maxOutputTokens: maxOutputTokens,
                        truncation: truncation,
                        prompt: prompt
                    )
                )
            }
            public func hangup() async throws(OpenAI.Failure) { try await self.contract.realtime.calls.hangup(callId: self.callId) }
            public func refer(targetUri: String) async throws(OpenAI.Failure) {
                try await self.contract.realtime.calls.refer(callId: self.callId, OpenAI.API.Realtime.Calls.Request.Refer(targetUri: targetUri))
            }
            public func reject(statusCode: Int64? = nil) async throws(OpenAI.Failure) {
                try await self.contract.realtime.calls.reject(callId: self.callId, OpenAI.API.Realtime.Calls.Request.Reject(statusCode: statusCode))
            }
        }
    }
}
