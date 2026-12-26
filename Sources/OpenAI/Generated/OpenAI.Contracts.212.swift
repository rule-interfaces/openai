import OpenAI_Contracts_2
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path {
    public struct Batch: Sendable {
        package let contract: OpenAIContracts.API
        package let batchId: String
    }
}

extension OpenAI.Path {
    public func batch(_ batchId: String) -> OpenAI.Path.Batch { .init(contract: contract, batchId: batchId) }
}

extension OpenAI.Path.Batch {
    public func get() async throws(OpenAI.Failure) -> OpenAI.Batch { try await self.contract.batches.get(batchId: self.batchId) }

    public func cancel() async throws(OpenAI.Failure) -> OpenAI.Batch { try await self.contract.batches.cancel(batchId: self.batchId) }
}
