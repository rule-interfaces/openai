import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.FineTuning.FineTuningJob {
    public struct Events: Sendable {
        package let contract: OpenAIContracts.API
        package let fineTuningJobId: String
    }
}

extension OpenAI.Path.FineTuning.FineTuningJob {
    public var events: OpenAI.Path.FineTuning.FineTuningJob.Events { .init(contract: contract, fineTuningJobId: fineTuningJobId) }
}

extension OpenAI.Path.FineTuning.FineTuningJob.Events {
    public func list(after: String? = nil, limit: Int64? = nil) async throws(OpenAI.Failure) -> OpenAI.ListFineTuningJobEventsResponse {
        try await self.contract.fineTuning.jobs.events.list(fineTuningJobId: self.fineTuningJobId, OpenAIContracts3.FineTuning.Jobs.Events.Request.ListQuery(after: after, limit: limit))
    }
}
