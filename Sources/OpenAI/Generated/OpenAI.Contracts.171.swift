extension OpenAI {
    public struct Path: Sendable {
        let contract: OpenAI.API
        public var responses: OpenAI.Path.Responses { .init(contract: contract) }
        public var assistants: OpenAI.Path.Assistants { .init(contract: contract) }
        public var audio: OpenAI.Path.Audio { .init(contract: contract) }
        public var batches: OpenAI.Path.Batches { .init(contract: contract) }
        public var chat: OpenAI.Path.Chat { .init(contract: contract) }
        public var completions: OpenAI.Path.Completions { .init(contract: contract) }
        public var containers: OpenAI.Path.Containers { .init(contract: contract) }
        public var conversations: OpenAI.Path.Conversations { .init(contract: contract) }
        public var embeddings: OpenAI.Path.Embeddings { .init(contract: contract) }
        public var evals: OpenAI.Path.Evals { .init(contract: contract) }
        public var files: OpenAI.Path.Files { .init(contract: contract) }
        public var fineTuning: OpenAI.Path.FineTuning { .init(contract: contract) }
        public var images: OpenAI.Path.Images { .init(contract: contract) }
        public var live: OpenAI.Path.Live { .init(contract: contract) }
        public var models: OpenAI.Path.Models { .init(contract: contract) }
        public var moderations: OpenAI.Path.Moderations { .init(contract: contract) }
        public var organization: OpenAI.Path.Organization { .init(contract: contract) }
        public var projects: OpenAI.Path.Projects { .init(contract: contract) }
        public var realtime: OpenAI.Path.Realtime { .init(contract: contract) }
        public var threads: OpenAI.Path.Threads { .init(contract: contract) }
        public var uploads: OpenAI.Path.Uploads { .init(contract: contract) }
        public var vectorStores: OpenAI.Path.VectorStores { .init(contract: contract) }
        public var safety: OpenAI.Path.Safety { .init(contract: contract) }
        public var contentProvenanceChecks: OpenAI.Path.ContentProvenanceChecks { .init(contract: contract) }
        public var videos: OpenAI.Path.Videos { .init(contract: contract) }
        public var skills: OpenAI.Path.Skills { .init(contract: contract) }
        public var chatkit: OpenAI.Path.Chatkit { .init(contract: contract) }
        public var decisions: OpenAI.Path.Decisions { .init(contract: contract) }
        public var agents: OpenAI.Path.Agents { .init(contract: contract) }
        public var vaults: OpenAI.Path.Vaults { .init(contract: contract) }
        public var webhookEndpoints: OpenAI.Path.WebhookEndpoints { .init(contract: contract) }
        public var webhookEventTypes: OpenAI.Path.WebhookEventTypes { .init(contract: contract) }
        public func response(_ responseId: String) -> OpenAI.Path.Response { .init(contract: contract, responseId: responseId) }
        public func assistant(_ assistantId: String) -> OpenAI.Path.Assistant { .init(contract: contract, assistantId: assistantId) }
        public func batch(_ batchId: String) -> OpenAI.Path.Batch { .init(contract: contract, batchId: batchId) }
        public func container(_ containerId: String) -> OpenAI.Path.Container { .init(contract: contract, containerId: containerId) }
        public func conversation(_ conversationId: String) -> OpenAI.Path.Conversation { .init(contract: contract, conversationId: conversationId) }
        public func eval(_ evalId: String) -> OpenAI.Path.Eval { .init(contract: contract, evalId: evalId) }
        public func file(_ fileId: String) -> OpenAI.Path.File { .init(contract: contract, fileId: fileId) }
        public func model(_ model: String) -> OpenAI.Path.Model { .init(contract: contract, model: model) }
        public func project(_ projectId: String) -> OpenAI.Path.Project { .init(contract: contract, projectId: projectId) }
        public func thread(_ threadId: String) -> OpenAI.Path.Thread { .init(contract: contract, threadId: threadId) }
        public func upload(_ uploadId: String) -> OpenAI.Path.Upload { .init(contract: contract, uploadId: uploadId) }
        public func vectorStore(_ vectorStoreId: String) -> OpenAI.Path.VectorStore { .init(contract: contract, vectorStoreId: vectorStoreId) }
        public func video(_ videoId: String) -> OpenAI.Path.Video { .init(contract: contract, videoId: videoId) }
        public func skill(_ skillId: String) -> OpenAI.Path.Skill { .init(contract: contract, skillId: skillId) }
        public func agent(_ agentId: String) -> OpenAI.Path.Agent { .init(contract: contract, agentId: agentId) }
        public func vault(_ vaultId: String) -> OpenAI.Path.Vault { .init(contract: contract, vaultId: vaultId) }
        public func webhookEndpoint(_ webhookEndpointId: String) -> OpenAI.Path.WebhookEndpoint { .init(contract: contract, webhookEndpointId: webhookEndpointId) }

        public init(_ api: OpenAI.API) { contract = api }
    }
}
