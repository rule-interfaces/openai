public import Byte
public import HTTP
public import HTTP_Router_Reply
public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Realtime {
    public struct Calls: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Realtime {
    public var calls: OpenAI.Path.Realtime.Calls { .init(contract: contract) }
}

extension OpenAI.Path.Realtime.Calls {
    public func create(sdp: String, session: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session? = nil) async throws(OpenAI.Failure) -> [Byte] {
        try await self.contract.realtime.calls.create(OpenAIContracts3.Realtime.Calls.Request.Create(sdp: sdp, session: session)).body
    }

    public func createReply(
        sdp: String,
        session: OpenAIContracts3.Realtime.Calls.Request.Create.Values.Session? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Reply.Message<OpenAIContracts3.Realtime.Calls.Reply.CreateHeaders, [Byte]> {
        try await self.contract.realtime.calls.create(OpenAIContracts3.Realtime.Calls.Request.Create(sdp: sdp, session: session))
    }
}
