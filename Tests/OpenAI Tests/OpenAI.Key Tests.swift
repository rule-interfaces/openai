import OpenAI
import Testing

@Suite
struct `OpenAI.Key Tests` {}

extension `OpenAI.Key Tests` {
    @Test
    func `a key refuses empty text and shows no secret in its descriptions or dump`() throws {
        #expect(throws: OpenAI.Key.Error.empty) { _ = try OpenAI.Key("") }
        let key = try OpenAI.Key("sk-secret-123")
        var dump = ""
        Swift.dump(key, to: &dump)
        #expect(key.description == "OpenAI.Key(redacted)")
        #expect(key.debugDescription == "OpenAI.Key(redacted)")
        #expect("\(key)" == "OpenAI.Key(redacted)")
        #expect(String(reflecting: key) == "OpenAI.Key(redacted)")
        #expect(dump == "- OpenAI.Key(redacted)\n")
    }
}
