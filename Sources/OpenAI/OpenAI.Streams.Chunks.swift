public import Byte
import JSON
import WHATWG_HTML
public import WHATWG_HTML_Server_Sent_Events

extension OpenAI.Streams {
    public struct Chunks: Sendable {
        let events: WHATWG.HTML.Event.Stream.Events<OpenAI.Failure>

        public init<Bytes: AsyncSequence & Sendable>(_ body: Bytes) where Bytes.Element == [Byte] {
            self.events = .init(body.map { chunk in chunk.map(\.bitPattern) }) { _ in .unreachable }
        }

        public init(_ chunks: [OpenAI.CreateChatCompletionStreamResponse]) {
            let written = chunks.map(OpenAI.Streams.Event.chunk) + [.done]
            self.events = .init {
                var pending = ArraySlice(written)
                return .init { () throws(OpenAI.Failure) -> [UInt8]? in
                    guard let next = pending.popFirst() else { return nil }
                    do throws(JSON.Error) {
                        return try next.event().bytes
                    } catch {
                        throw .unreadable
                    }
                }
            }
        }
    }
}

extension OpenAI.Streams.Chunks: AsyncSequence {
    public typealias Element = OpenAI.CreateChatCompletionStreamResponse

    public typealias Failure = OpenAI.Failure

    public func makeAsyncIterator() -> Iterator {
        Iterator(events: events.makeAsyncIterator())
    }
}
