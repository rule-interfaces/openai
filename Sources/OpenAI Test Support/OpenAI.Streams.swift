public import OpenAI

extension OpenAI.Streams {
    public static func answering(_ chunks: [OpenAI.CreateChatCompletionStreamResponse]) -> Self {
        Self(chat: { _ throws(OpenAI.Failure) in OpenAI.Streams.Chunks(chunks) })
    }

    public static func failing(_ failure: OpenAI.Failure) -> Self {
        Self(chat: { _ throws(OpenAI.Failure) in throw failure })
    }

    public static func served(_ streams: OpenAI.Streams) -> @Sendable (HTTP.Router.Request) async -> HTTP.Router.Response {
        { request in await HTTP.answer(request, with: streams) }
    }
}
