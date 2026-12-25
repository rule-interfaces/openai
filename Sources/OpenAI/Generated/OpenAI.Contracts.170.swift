public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAI {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var responses: OpenAI.API.Responses { get }
            var assistants: OpenAI.API.Assistants { get }
            var audio: OpenAI.API.Audio { get }
            var batches: OpenAI.API.Batches { get }
            var chat: OpenAI.API.Chat { get }
            var completions: OpenAI.API.Completions { get }
            var containers: OpenAI.API.Containers { get }
            var conversations: OpenAI.API.Conversations { get }
            var embeddings: OpenAI.API.Embeddings { get }
            var evals: OpenAI.API.Evals { get }
            var files: OpenAI.API.Files { get }
            var fineTuning: OpenAI.API.FineTuning { get }
            var images: OpenAI.API.Images { get }
            var live: OpenAI.API.Live { get }
            var models: OpenAI.API.Models { get }
            var moderations: OpenAI.API.Moderations { get }
            var organization: OpenAI.API.Organization { get }
            var projects: OpenAI.API.Projects { get }
            var realtime: OpenAI.API.Realtime { get }
            var threads: OpenAI.API.Threads { get }
            var uploads: OpenAI.API.Uploads { get }
            var vectorStores: OpenAI.API.VectorStores { get }
            var safety: OpenAI.API.Safety { get }
            var contentProvenanceChecks: OpenAI.API.ContentProvenanceChecks { get }
            var videos: OpenAI.API.Videos { get }
            var skills: OpenAI.API.Skills { get }
            var chatkit: OpenAI.API.Chatkit { get }
            var decisions: OpenAI.API.Decisions { get }
            var agents: OpenAI.API.Agents { get }
            var vaults: OpenAI.API.Vaults { get }
            var webhookEndpoints: OpenAI.API.WebhookEndpoints { get }
            var webhookEventTypes: OpenAI.API.WebhookEventTypes { get }
        }
    }
}

extension OpenAI.API: HTTP.Interface {}
