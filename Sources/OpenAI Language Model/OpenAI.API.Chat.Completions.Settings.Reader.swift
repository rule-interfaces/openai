#if LanguageModel
    import Language_Model
    import OpenAI

    extension OpenAI.API.Chat.Completions.Settings {
        struct Reader {
            var chunks: HTTP.Stream<OpenAI.CreateChatCompletionStreamResponse, OpenAI.Failure>.Iterator
            var deltas: [OpenAI.ChatCompletionMessageToolCallChunk] = []
            var tokens: Language.Model.Tokens?
            var ended = false

            init(_ chunks: HTTP.Stream<OpenAI.CreateChatCompletionStreamResponse, OpenAI.Failure>) {
                self.chunks = chunks.makeAsyncIterator()
            }
        }
    }

    extension OpenAI.API.Chat.Completions.Settings.Reader {
        mutating func next() async throws(Language.Model.Error) -> Language.Model.Reply? {
            while let chunk = try await chunk() {
                if let usage = chunk.usage { tokens = OpenAI.API.Chat.Completions.Settings.tokens(usage) }
                guard let choice = chunk.choices.first(where: { $0.index == 0 }) else { continue }
                deltas += choice.delta.toolCalls ?? []
                let piece = Language.Model.Reply(
                    text: choice.delta.content ?? "",
                    uses: choice.finishReason == nil ? [] : try uses()
                )
                if !piece.text.isEmpty || !piece.uses.isEmpty { return piece }
            }
            guard !ended else { return nil }
            ended = true
            let last = Language.Model.Reply(text: "", uses: try uses(), tokens: tokens)
            return last.uses.isEmpty && last.tokens == nil ? nil : last
        }

        private mutating func chunk() async throws(Language.Model.Error) -> OpenAI.CreateChatCompletionStreamResponse? {
            do throws(OpenAI.Failure) {
                return try await chunks.next()
            } catch {
                throw OpenAI.API.Chat.Completions.Settings.failure(error, tokens: tokens)
            }
        }

        private mutating func uses() throws(Language.Model.Error) -> [Language.Model.Use] {
            defer { deltas = [] }
            do throws(OpenAI.ChatCompletionMessageToolCallChunk.Incomplete) {
                return try OpenAI.ChatCompletionMessageToolCallChunk.join(deltas)
                    .map(OpenAI.API.Chat.Completions.Settings.use)
            } catch {
                throw Language.Model.Error(.malformed, tokens: tokens)
            }
        }
    }
#endif
