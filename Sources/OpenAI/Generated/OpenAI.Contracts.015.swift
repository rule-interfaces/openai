public import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI.Path {
    public struct Batches: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path {
    public var batches: OpenAI.Path.Batches { .init(contract: contract) }
}

extension OpenAI.Path.Batches {
    public func list(after: String? = nil, limit: Int64? = nil) async throws(OpenAI.Failure) -> OpenAI.ListBatchesResponse {
        try await self.contract.batches.list(OpenAIContracts2.Batches.Request.ListQuery(after: after, limit: limit))
    }

    public func create(
        inputFileId: String,
        endpoint: OpenAIContracts2.Batches.Request.Create.Endpoint,
        metadata: [String: String]? = nil,
        outputExpiresAfter: OpenAI.BatchFileExpirationAfter? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.Batch {
        try await self.contract.batches.create(OpenAIContracts2.Batches.Request.Create(inputFileId: inputFileId, endpoint: endpoint, metadata: metadata, outputExpiresAfter: outputExpiresAfter))
    }
}
