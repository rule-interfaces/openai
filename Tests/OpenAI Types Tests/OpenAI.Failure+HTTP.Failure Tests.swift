import HTTP_Router
import OpenAI_Types
import Testing

@Suite
struct `OpenAI.Failure+HTTP.Failure Tests` {}

extension `OpenAI.Failure+HTTP.Failure Tests` {
    @Test
    func `an unreachable server and an unreadable answer are told apart`() {
        struct Offline: Swift.Error {}
        #expect(OpenAI.Failure.unreachable(Offline()) == .unreachable)
        #expect(OpenAI.Failure.unreadable(.malformed) == .unreadable)
    }
}
