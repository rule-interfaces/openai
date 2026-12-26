public import OpenAI_Types

extension OpenAI {
    public struct Path: Sendable {
        package let contract: OpenAIContracts.API

        public init(_ api: OpenAIContracts.API) { contract = api }
    }
}
