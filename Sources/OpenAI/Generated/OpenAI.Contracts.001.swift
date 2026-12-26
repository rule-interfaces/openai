public import HTTP
public import HTTP_Router_Interface
public import Interface
public import OpenAI_Contracts_2
public import OpenAI_Contracts_3
public import OpenAI_Contracts_4
public import OpenAI_Contracts_5

extension OpenAIContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var responses: OpenAIContracts2.Responses { get }
            var assistants: OpenAIContracts2.Assistants { get }
            var audio: OpenAIContracts2.Audio { get }
            var batches: OpenAIContracts2.Batches { get }
            var chat: OpenAIContracts2.Chat { get }
            var completions: OpenAIContracts2.Completions { get }
            var containers: OpenAIContracts2.Containers { get }
            var conversations: OpenAIContracts2.Conversations { get }
            var embeddings: OpenAIContracts2.Embeddings { get }
            var evals: OpenAIContracts3.Evals { get }
            var files: OpenAIContracts3.Files { get }
            var fineTuning: OpenAIContracts3.FineTuning { get }
            var images: OpenAIContracts3.Images { get }
            var live: OpenAIContracts3.Live { get }
            var models: OpenAIContracts3.Models { get }
            var moderations: OpenAIContracts3.Moderations { get }
            var organization: OpenAIContracts5.Organization { get }
            var projects: OpenAIContracts3.Projects { get }
            var realtime: OpenAIContracts3.Realtime { get }
            var threads: OpenAIContracts3.Threads { get }
            var uploads: OpenAIContracts3.Uploads { get }
            var vectorStores: OpenAIContracts3.VectorStores { get }
            var safety: OpenAIContracts4.Safety { get }
            var contentProvenanceChecks: OpenAIContracts4.ContentProvenanceChecks { get }
            var videos: OpenAIContracts4.Videos { get }
            var skills: OpenAIContracts4.Skills { get }
            var chatkit: OpenAIContracts4.Chatkit { get }
            var decisions: OpenAIContracts4.Decisions { get }
            var agents: OpenAIContracts4.Agents { get }
            var vaults: OpenAIContracts4.Vaults { get }
            var webhookEndpoints: OpenAIContracts4.WebhookEndpoints { get }
            var webhookEventTypes: OpenAIContracts4.WebhookEventTypes { get }
        }
    }
}

extension OpenAIContracts.API: HTTP.Interface {}

extension OpenAIContracts.API {
    public typealias Responses = OpenAIContracts2.Responses
}

extension OpenAIContracts.API {
    public typealias Assistants = OpenAIContracts2.Assistants
}

extension OpenAIContracts.API {
    public typealias Audio = OpenAIContracts2.Audio
}

extension OpenAIContracts.API {
    public typealias Batches = OpenAIContracts2.Batches
}

extension OpenAIContracts.API {
    public typealias Chat = OpenAIContracts2.Chat
}

extension OpenAIContracts.API {
    public typealias Completions = OpenAIContracts2.Completions
}

extension OpenAIContracts.API {
    public typealias Containers = OpenAIContracts2.Containers
}

extension OpenAIContracts.API {
    public typealias Conversations = OpenAIContracts2.Conversations
}

extension OpenAIContracts.API {
    public typealias Embeddings = OpenAIContracts2.Embeddings
}

extension OpenAIContracts.API {
    public typealias Evals = OpenAIContracts3.Evals
}

extension OpenAIContracts.API {
    public typealias Files = OpenAIContracts3.Files
}

extension OpenAIContracts.API {
    public typealias FineTuning = OpenAIContracts3.FineTuning
}

extension OpenAIContracts.API {
    public typealias Images = OpenAIContracts3.Images
}

extension OpenAIContracts.API {
    public typealias Live = OpenAIContracts3.Live
}

extension OpenAIContracts.API {
    public typealias Models = OpenAIContracts3.Models
}

extension OpenAIContracts.API {
    public typealias Moderations = OpenAIContracts3.Moderations
}

extension OpenAIContracts.API {
    public typealias Organization = OpenAIContracts5.Organization
}

extension OpenAIContracts.API {
    public typealias Projects = OpenAIContracts3.Projects
}

extension OpenAIContracts.API {
    public typealias Realtime = OpenAIContracts3.Realtime
}

extension OpenAIContracts.API {
    public typealias Threads = OpenAIContracts3.Threads
}

extension OpenAIContracts.API {
    public typealias Uploads = OpenAIContracts3.Uploads
}

extension OpenAIContracts.API {
    public typealias VectorStores = OpenAIContracts3.VectorStores
}

extension OpenAIContracts.API {
    public typealias Safety = OpenAIContracts4.Safety
}

extension OpenAIContracts.API {
    public typealias ContentProvenanceChecks = OpenAIContracts4.ContentProvenanceChecks
}

extension OpenAIContracts.API {
    public typealias Videos = OpenAIContracts4.Videos
}

extension OpenAIContracts.API {
    public typealias Skills = OpenAIContracts4.Skills
}

extension OpenAIContracts.API {
    public typealias Chatkit = OpenAIContracts4.Chatkit
}

extension OpenAIContracts.API {
    public typealias Decisions = OpenAIContracts4.Decisions
}

extension OpenAIContracts.API {
    public typealias Agents = OpenAIContracts4.Agents
}

extension OpenAIContracts.API {
    public typealias Vaults = OpenAIContracts4.Vaults
}

extension OpenAIContracts.API {
    public typealias WebhookEndpoints = OpenAIContracts4.WebhookEndpoints
}

extension OpenAIContracts.API {
    public typealias WebhookEventTypes = OpenAIContracts4.WebhookEventTypes
}
