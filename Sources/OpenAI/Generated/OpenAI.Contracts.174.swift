public import Byte
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension OpenAI.Path {
    public struct Audio: Sendable {
        let contract: OpenAI.API
        public var speech: OpenAI.Path.Audio.Speech { .init(contract: contract) }
        public var transcriptions: OpenAI.Path.Audio.Transcriptions { .init(contract: contract) }
        public var translations: OpenAI.Path.Audio.Translations { .init(contract: contract) }
        public var voiceConsents: OpenAI.Path.Audio.VoiceConsents { .init(contract: contract) }
        public var voices: OpenAI.Path.Audio.Voices { .init(contract: contract) }
        public func consent(_ consentId: String) -> OpenAI.Path.Audio.Consent { .init(contract: contract, consentId: consentId) }
        public func voice(_ voiceId: String) -> OpenAI.Path.Audio.Voice { .init(contract: contract, voiceId: voiceId) }

        public struct Speech: Sendable {
            let contract: OpenAI.API
            public func create(
                model: OpenAI.API.Audio.Speech.Request.Create.Model,
                input: String,
                voice: OpenAI.API.Audio.Speech.Request.Create.Voice,
                instructions: String? = nil,
                responseFormat: OpenAI.API.Audio.Speech.Request.Create.ResponseFormat? = nil,
                speed: Double? = nil,
                streamFormat: OpenAI.API.Audio.Speech.Request.Create.StreamFormat? = nil
            ) async throws(OpenAI.Failure) -> [Byte] {
                try await self.contract.audio.speech.create(
                    OpenAI.API.Audio.Speech.Request.Create(
                        model: model,
                        input: input,
                        voice: voice,
                        instructions: instructions,
                        responseFormat: responseFormat,
                        speed: speed,
                        streamFormat: streamFormat
                    )
                )
            }
        }

        public struct Transcriptions: Sendable {
            let contract: OpenAI.API
            public func create(
                file: HTTP.Body.Multipart.File,
                model: String,
                language: String? = nil,
                languages: [String]? = nil,
                keywords: [String]? = nil,
                prompt: String? = nil,
                responseFormat: OpenAI.API.Audio.Transcriptions.Request.Create.Values.ResponseFormat? = nil,
                temperature: Double? = nil,
                include: [String]? = nil,
                timestampGranularities: [OpenAI.API.Audio.Transcriptions.Request.Create.Values.TimestampGranularities]? = nil,
                stream: Bool? = nil,
                chunkingStrategy: OpenAI.API.Audio.Transcriptions.Request.Create.Values.ChunkingStrategy? = nil,
                knownSpeakerNames: [String]? = nil,
                knownSpeakerReferences: [String]? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.API.Audio.Transcriptions.Reply.Create {
                try await self.contract.audio.transcriptions.create(
                    OpenAI.API.Audio.Transcriptions.Request.Create(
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
                        stream: stream,
                        chunkingStrategy: chunkingStrategy,
                        knownSpeakerNames: knownSpeakerNames,
                        knownSpeakerReferences: knownSpeakerReferences
                    )
                )
            }
        }

        public struct Translations: Sendable {
            let contract: OpenAI.API
            public func create(
                file: HTTP.Body.Multipart.File,
                model: String,
                prompt: String? = nil,
                responseFormat: OpenAI.API.Audio.Translations.Request.Create.Values.ResponseFormat? = nil,
                temperature: Double? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.API.Audio.Translations.Reply.Create {
                try await self.contract.audio.translations.create(
                    OpenAI.API.Audio.Translations.Request.Create(file: file, model: model, prompt: prompt, responseFormat: responseFormat, temperature: temperature)
                )
            }
        }

        public struct VoiceConsents: Sendable {
            let contract: OpenAI.API
            public func list(after: String? = nil, limit: Int64? = nil) async throws(OpenAI.Failure) -> OpenAI.VoiceConsentListResource {
                try await self.contract.audio.voiceConsents.list(OpenAI.API.Audio.VoiceConsents.Request.ListQuery(after: after, limit: limit))
            }
            public func create(recording: HTTP.Body.Multipart.File, name: String, language: String) async throws(OpenAI.Failure) -> OpenAI.VoiceConsentResource {
                try await self.contract.audio.voiceConsents.create(OpenAI.API.Audio.VoiceConsents.Request.Create(recording: recording, name: name, language: language))
            }
        }

        public struct Voices: Sendable {
            let contract: OpenAI.API
            public func create(
                type: String,
                name: String,
                prompt: String,
                scriptHint: String? = nil,
                model: OpenAI.API.Audio.Voices.Request.Create.Model? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.VoiceResource {
                try await self.contract.audio.voices.create(OpenAI.API.Audio.Voices.Request.Create(type: type, name: name, prompt: prompt, scriptHint: scriptHint, model: model))
            }
        }

        public struct Consent: Sendable {
            let contract: OpenAI.API
            let consentId: String
            public func get() async throws(OpenAI.Failure) -> OpenAI.VoiceConsentResource { try await self.contract.audio.voiceConsents.get(consentId: self.consentId) }
            public func update(name: String) async throws(OpenAI.Failure) -> OpenAI.VoiceConsentResource {
                try await self.contract.audio.voiceConsents.update(consentId: self.consentId, OpenAI.API.Audio.VoiceConsents.Request.Update(name: name))
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.VoiceConsentDeletedResource { try await self.contract.audio.voiceConsents.delete(consentId: self.consentId) }
        }

        public struct Voice: Sendable {
            let contract: OpenAI.API
            let voiceId: String
            public func delete() async throws(OpenAI.Failure) -> OpenAI.VoiceDeletedResource { try await self.contract.audio.voices.delete(voiceId: self.voiceId) }
        }
    }
}
