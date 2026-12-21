import IETF_RFC_8259
import OpenAI
import Testing

extension OpenAI.Chat.Completions.Format {
    @Suite struct Test {
        @Suite struct Unit {}
    }
}

extension OpenAI.Chat.Completions.Format.Test.Unit {
    @Test(arguments: [
        #"{"type":"text"}"#,
        #"{"type":"json_object"}"#,
        #"{"type":"json_schema","json_schema":{"name":"reply","schema":{"type":"object"}}}"#,
        #"{"type":"json_schema","json_schema":{"name":"reply","schema":{"type":"object"},"strict":true}}"#,
    ])
    func `every response format encodes back to the same JSON`(body: String) throws {
        #expect(try Completions.Format(json: json(body)).json == (try json(body)))
    }

    @Test
    func `a response format of another type, or a schema without one, is refused`() {
        #expect(throws: OpenAI.Decode.Error.mismatch("type")) {
            try Completions.Format(json: json(#"{"type":"grammar"}"#))
        }
        #expect(throws: OpenAI.Decode.Error.missing("schema")) {
            try Completions.Format(json: json(#"{"type":"json_schema","json_schema":{"name":"reply"}}"#))
        }
    }
}
