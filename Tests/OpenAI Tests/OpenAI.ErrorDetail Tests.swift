import Byte
import HTTP
import HTTP_Router
import IETF_RFC_9110
import OpenAI
import Testing

extension OpenAI.ErrorDetail {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension OpenAI.ErrorDetail.Test {
    static func failure(_ body: String) throws(HTTP.Router.Error) -> OpenAI.Failure {
        var response = HTTP.Router.Response(status: .init(401), content: [Byte](utf8: body))
        return try OpenAI.Failure.refusal.parse(&response)
    }
}

extension OpenAI.ErrorDetail.Test.Unit {
    @Test
    func `a refusal whose code is null keeps its message and its type`() throws {
        let body = #"{"error":{"message":"Slow down.","type":"rate_limit_exceeded","param":null,"code":null}}"#
        let error = OpenAI.ErrorDetail(message: "Slow down.", type: "rate_limit_exceeded")
        #expect(try OpenAI.ErrorDetail.Test.failure(body) == .refused(error, .init(401)))
    }

    @Test
    func `an error body holds the message, the type, the parameter and the code, and is written back`() throws {
        let body =
            #"{"error":{"message":"Incorrect API key provided.","type":"invalid_request_error","code":"invalid_api_key","param":"model"}}"#
        let expected = OpenAI.Failure.refused(
            OpenAI.ErrorDetail(
                message: "Incorrect API key provided.",
                type: "invalid_request_error",
                code: "invalid_api_key",
                param: "model"
            ),
            .init(401)
        )
        #expect(try OpenAI.ErrorDetail.Test.failure(body) == expected)
        var response = HTTP.Router.Response(status: .ok)
        try OpenAI.Failure.refusal.serialize(expected, into: &response)
        #expect(String(decoding: (response.content ?? []).map(\.bitPattern), as: UTF8.self) == body)
        #expect(response.status == .init(401))
    }

    @Test(.timeLimit(.minutes(1)))
    func `an unreachable server and an unreadable answer are told apart`() async {
        struct Offline: Swift.Error {}
        #expect(OpenAI.Failure.unreachable(Offline()) == .unreachable)
        #expect(OpenAI.Failure.unreadable(.malformed) == .unreadable)

        let broken = AsyncThrowingStream<[Byte], any Swift.Error> { $0.finish(throwing: Offline()) }
        await #expect(throws: OpenAI.Failure.unreachable) {
            for try await _ in OpenAI.Streams.Chunks(broken) {}
        }
    }
}

extension OpenAI.ErrorDetail.Test.`Edge Case` {
    @Test
    func `a field the types do not know is ignored`() throws {
        let body = #"{"error":{"message":"M","type":"T","zz_new":1},"zz_new":1}"#
        #expect(try OpenAI.ErrorDetail.Test.failure(body) == .refused(.init(message: "M", type: "T"), .init(401)))
    }
}
