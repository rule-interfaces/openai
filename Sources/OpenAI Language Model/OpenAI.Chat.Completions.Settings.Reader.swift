#if LanguageModel
    import Language_Model
    import OpenAI

    extension OpenAI.Chat.Completions.Settings {
        struct Reader {
            var chunks: OpenAI.Chat.Completions.Chunks.Iterator
            var deltas: [OpenAI.Chat.Completions.Tool.Call.Delta] = []
            var tokens: Language.Model.Tokens?
            var ended = false

            init(_ chunks: OpenAI.Chat.Completions.Chunks) {
                self.chunks = chunks.makeAsyncIterator()
            }
        }
    }

    extension OpenAI.Chat.Completions.Settings.Reader {
        mutating func next() async throws(Language.Model.Error) -> Language.Model.Reply? {
            while let chunk = try await chunk() {
                if let usage = chunk.usage { tokens = Language.Model.Tokens(usage.total) }
                guard let choice = chunk.choices.first(where: { $0.index == .zero }) else { continue }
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

        private mutating func chunk() async throws(Language.Model.Error) -> OpenAI.Chat.Completions.Chunk? {
            do throws(OpenAI.Failure) {
                return try await chunks.next()
            } catch {
                throw OpenAI.Chat.Completions.Settings.failure(error, tokens: tokens)
            }
        }

        private mutating func uses() throws(Language.Model.Error) -> [Language.Model.Use] {
            defer { deltas = [] }
            do throws(OpenAI.Decode.Error) {
                return try OpenAI.Chat.Completions.Tool.Call.join(deltas)
                    .map(OpenAI.Chat.Completions.Settings.use)
            } catch {
                throw Language.Model.Error(.malformed, tokens: tokens)
            }
        }
    }
#endif
