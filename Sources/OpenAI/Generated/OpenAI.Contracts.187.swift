extension OpenAI.Path {
    public struct Moderations: Sendable {
        let contract: OpenAI.API
        public func create(
            input: OpenAI.API.Moderations.Request.Create.Input,
            model: OpenAI.API.Moderations.Request.Create.Model? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.API.Moderations.Reply.Create { try await self.contract.moderations.create(OpenAI.API.Moderations.Request.Create(input: input, model: model)) }
    }
}
