public import JSON
public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.FineTuning.Alpha.Graders {
    public struct Run: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.FineTuning.Alpha.Graders {
    public var run: OpenAI.Path.FineTuning.Alpha.Graders.Run { .init(contract: contract) }
}

extension OpenAI.Path.FineTuning.Alpha.Graders.Run {
    public func create(grader: OpenAIContracts3.FineTuning.Alpha.Graders.Run.Request.Create.Grader, modelSample: String, item: JSON? = nil) async throws(OpenAI.Failure) -> OpenAI.RunGraderResponse {
        try await self.contract.fineTuning.alpha.graders.run.create(OpenAIContracts3.FineTuning.Alpha.Graders.Run.Request.Create(grader: grader, modelSample: modelSample, item: item))
    }
}
