import Byte
import IETF_RFC_8259
import OpenAI
import Testing

extension OpenAI.Error {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension OpenAI.Error.Test.Unit {
    @Test
    func `an error body holds the message, the type, the parameter and the code`() throws {
        let body =
            #"{"error":{"message":"Incorrect API key provided.","type":"invalid_request_error","param":null,"code":"invalid_api_key"}}"#
        let error = try OpenAI.Error(bytes: bytes(body))
        let expected = OpenAI.Error(
            message: "Incorrect API key provided.",
            type: "invalid_request_error",
            code: "invalid_api_key"
        )
        #expect(error == expected)
        #expect(text(error.bytes) == body)
    }
}

extension OpenAI.Error.Test.Unit {
    @Test
    func `an error body writes the parameter it names`() throws {
        let body = #"{"error":{"message":"M","type":"T","param":"model","code":null}}"#
        let error = try OpenAI.Error(bytes: bytes(body))
        #expect(error.param == "model")
        #expect(text(error.bytes) == body)
    }

    @Test
    func `the text of a message's content joins its text parts`() {
        let parts = OpenAI.Chat.Completions.Message.Content.parts([.text("a "), .text("tarn")])
        #expect(parts.text == "a tarn")
        #expect(("lake" as OpenAI.Chat.Completions.Message.Content).text == "lake")
    }

    @Test(.timeLimit(.minutes(1)))
    func `an unreachable server and an unreadable answer are told apart`() async {
        struct Offline: Swift.Error {}
        #expect(OpenAI.Failure.unreachable(Offline()) == .unreachable)
        #expect(OpenAI.Failure.unreadable(.malformed) == .unreadable)

        let broken = AsyncThrowingStream<[Byte], any Swift.Error> { $0.finish(throwing: Offline()) }
        await #expect(throws: OpenAI.Failure.unreachable) {
            for try await _ in OpenAI.Chat.Completions.Chunks(broken) {}
        }
    }
}

extension OpenAI.Error.Test.`Edge Case` {
    @Test
    func `a field the types do not know is ignored`() throws {
        let body = #"{"error":{"message":"M","type":"T","zz_new":1},"zz_new":1}"#
        #expect(try OpenAI.Error(bytes: bytes(body)) == .init(message: "M", type: "T"))
    }
}
