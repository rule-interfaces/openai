import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.FineTuning {
    public struct FineTuningJob: Sendable {
        package let contract: OpenAIContracts.API
        package let fineTuningJobId: String
    }
}

extension OpenAI.Path.FineTuning {
    public func fineTuningJob(_ fineTuningJobId: String) -> OpenAI.Path.FineTuning.FineTuningJob { .init(contract: contract, fineTuningJobId: fineTuningJobId) }
}

extension OpenAI.Path.FineTuning.FineTuningJob {
    public func get() async throws(OpenAI.Failure) -> OpenAI.FineTuningJob { try await self.contract.fineTuning.jobs.get(fineTuningJobId: self.fineTuningJobId) }

    public func cancel() async throws(OpenAI.Failure) -> OpenAI.FineTuningJob { try await self.contract.fineTuning.jobs.cancel(fineTuningJobId: self.fineTuningJobId) }

    public func pause() async throws(OpenAI.Failure) -> OpenAI.FineTuningJob { try await self.contract.fineTuning.jobs.pause(fineTuningJobId: self.fineTuningJobId) }

    public func resume() async throws(OpenAI.Failure) -> OpenAI.FineTuningJob { try await self.contract.fineTuning.jobs.resume(fineTuningJobId: self.fineTuningJobId) }
}
