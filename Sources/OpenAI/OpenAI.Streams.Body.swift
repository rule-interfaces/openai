import Coder
public import JSON

extension OpenAI.Streams {
    @frozen public struct Body: Hashable, Sendable {
        public init() {}
    }
}

extension OpenAI.Streams.Body: JSON.Coding {
    public typealias Input = JSON.Span.Stream

    public typealias Output = OpenAI.API.Chat.Completions.Request.Create

    public typealias Buffer = [UInt8]

    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Output {
        let request = try Output.coder.parse(&input)
        guard request.stream == true else { throw .typeMismatch(expected: "stream: true", got: "no stream") }
        return request
    }

    public func serialize(_ output: borrowing Output, into buffer: inout [UInt8]) throws(JSON.Error) {
        var request = copy output
        request.stream = true
        try Output.coder.serialize(request, into: &buffer)
    }
}
