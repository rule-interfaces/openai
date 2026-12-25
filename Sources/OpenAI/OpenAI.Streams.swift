public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAI {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    @frozen public struct Streams: Streams.Interface, Sendable {
        public protocol Interface {
            func chat(
                _ request: OpenAI.API.Chat.Completions.Request.Create
            ) async throws(OpenAI.Failure) -> OpenAI.Streams.Chunks
        }
    }
}

extension OpenAI.Streams: HTTP.Interface {}
