import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension OpenAI.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension OpenAI.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response

    public typealias Output = OpenAI.Failure

    public typealias Buffer = HTTP.Router.Response

    public typealias Failure = HTTP.Router.Error

    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> OpenAI.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var error: OpenAI.ErrorDetail?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                error = try Envelope.coder.parse(content.span).error
            } catch {}
        }
        input.content = nil
        return .refused(error, input.status)
    }

    public func serialize(_ output: OpenAI.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let error, let status) = output else { throw .unprintable }
        buffer.status = status
        buffer.headers.remove(.contentType)
        guard let error else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Envelope.coder.serialize(Envelope(error: error), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.headers.append(HTTP.Field(name: .contentType, value: .init(unchecked: "application/json")))
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension OpenAI.Failure.Refusal: Swift.Equatable {}
extension OpenAI.Failure.Refusal: Swift.Hashable {}
