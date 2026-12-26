public import HTTP
public import HTTP_Router_Stream
public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path {
    public struct Response: Sendable {
        package let contract: OpenAIContracts.API
        package let responseId: String
    }
}

extension OpenAI.Path {
    public func response(_ responseId: String) -> OpenAI.Path.Response { .init(contract: contract, responseId: responseId) }
}

extension OpenAI.Path.Response {
    public func getBeta(_ query: OpenAIContracts2.Responses.Request.GetBetaQuery, _ headers: OpenAIContracts2.Responses.Request.GetBetaHeaders) async throws(OpenAI.Failure) -> OpenAI.BetaResponse {
        try await self.contract.responses.getBeta(responseId: self.responseId, query, headers)
    }

    public func getBetaStream(
        _ query: OpenAIContracts2.Responses.Request.GetBetaQuery,
        _ headers: OpenAIContracts2.Responses.Request.GetBetaHeaders
    ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.BetaResponseStreamEvent, OpenAI.Failure> {
        try await self.contract.responses.getBetaStream(responseId: self.responseId, query, headers)
    }

    public func deleteBeta(openaiBeta: [String]? = nil) async throws(OpenAI.Failure) -> OpenAIContracts2.Responses.Reply.DeleteBeta {
        try await self.contract.responses.deleteBeta(responseId: self.responseId, OpenAIContracts2.Responses.Request.DeleteBetaHeaders(openaiBeta: openaiBeta))
    }

    public func cancelBeta(openaiBeta: [String]? = nil) async throws(OpenAI.Failure) -> OpenAI.BetaResponse {
        try await self.contract.responses.cancelBeta(responseId: self.responseId, OpenAIContracts2.Responses.Request.CancelBetaHeaders(openaiBeta: openaiBeta))
    }

    public func get(
        include: [OpenAIContracts2.Responses.Request.GetQuery.Include]? = nil,
        startingAfter: Int64? = nil,
        includeObfuscation: Bool? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.Response {
        try await self.contract.responses.get(
            responseId: self.responseId,
            OpenAIContracts2.Responses.Request.GetQuery(include: include, startingAfter: startingAfter, includeObfuscation: includeObfuscation)
        )
    }

    public func getStream(
        include: [OpenAIContracts2.Responses.Request.GetQuery.Include]? = nil,
        startingAfter: Int64? = nil,
        includeObfuscation: Bool? = nil
    ) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.ResponseStreamEvent, OpenAI.Failure> {
        try await self.contract.responses.getStream(
            responseId: self.responseId,
            OpenAIContracts2.Responses.Request.GetQuery(include: include, startingAfter: startingAfter, includeObfuscation: includeObfuscation)
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAIContracts2.Responses.Reply.Delete { try await self.contract.responses.delete(responseId: self.responseId) }

    public func cancel() async throws(OpenAI.Failure) -> OpenAI.Response { try await self.contract.responses.cancel(responseId: self.responseId) }
}
