public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path {
    public struct Eval: Sendable {
        package let contract: OpenAIContracts.API
        package let evalId: String
    }
}

extension OpenAI.Path {
    public func eval(_ evalId: String) -> OpenAI.Path.Eval { .init(contract: contract, evalId: evalId) }
}

extension OpenAI.Path.Eval {
    public func get() async throws(OpenAI.Failure) -> OpenAI.Eval { try await self.contract.evals.get(evalId: self.evalId) }

    public func update(name: String? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.Eval {
        try await self.contract.evals.update(evalId: self.evalId, OpenAIContracts3.Evals.Request.Update(name: name, metadata: metadata))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAIContracts3.Evals.Reply.Delete { try await self.contract.evals.delete(evalId: self.evalId) }
}
