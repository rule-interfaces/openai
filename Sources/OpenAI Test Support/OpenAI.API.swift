#if !hasFeature(Embedded)
    import Interface
    public import OpenAI

    extension OpenAI.API {
        public static func answering(_ completion: OpenAI.CreateChatCompletionResponse) -> Self {
            creating { _ throws(OpenAI.Failure) in completion }
        }

        public static func failing(_ failure: OpenAI.Failure) -> Self {
            creating(
                { _ throws(OpenAI.Failure) in throw failure },
                streaming: { _ throws(OpenAI.Failure) in throw failure }
            )
        }

        public static func streaming(_ chunks: [OpenAI.CreateChatCompletionStreamResponse]) -> Self {
            creating(
                { _ throws(OpenAI.Failure) in throw .unreadable },
                streaming: { _ throws(OpenAI.Failure) in HTTP.Stream(chunks) }
            )
        }

        public static func creating(
            _ create:
                @escaping @Sendable (
                    OpenAI.API.Chat.Completions.Request.Create
                ) async throws(OpenAI.Failure) -> OpenAI.CreateChatCompletionResponse,
            streaming:
                @escaping @Sendable (
                    OpenAI.API.Chat.Completions.Request.Create
                ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.CreateChatCompletionStreamResponse, OpenAI.Failure> = {
                    _ throws(OpenAI.Failure) in throw .unreadable
                }
        ) -> Self {
            var api = Self(answering: Interface::Interface.Unimplemented.Answer<Self> { _ in })
            let rest = api.chat.completions
            api.chat.completions = .init(
                list: rest.list,
                createStream: { input throws(OpenAI.Failure) in try await streaming(input.request) },
                create: { input throws(OpenAI.Failure) in try await create(input.request) },
                get: rest.get,
                update: rest.update,
                delete: rest.delete,
                messages: rest.messages
            )
            return api
        }

        public static func served(_ api: OpenAI.API) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
            { request in await HTTP.answer(request, with: api) }
        }
    }
#endif
