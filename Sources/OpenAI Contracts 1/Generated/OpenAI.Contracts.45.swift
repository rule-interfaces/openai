public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts1.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var audioSpeeches: OpenAIContracts1.Organization.Usage.AudioSpeeches { get }
            var audioTranscriptions: OpenAIContracts1.Organization.Usage.AudioTranscriptions { get }
            var codeInterpreterSessions: OpenAIContracts1.Organization.Usage.CodeInterpreterSessions { get }
            var completions: OpenAIContracts1.Organization.Usage.Completions { get }
            var embeddings: OpenAIContracts1.Organization.Usage.Embeddings { get }
            var fileSearchCalls: OpenAIContracts1.Organization.Usage.FileSearchCalls { get }
            var images: OpenAIContracts1.Organization.Usage.Images { get }
            var moderations: OpenAIContracts1.Organization.Usage.Moderations { get }
            var vectorStores: OpenAIContracts1.Organization.Usage.VectorStores { get }
            var webSearchCalls: OpenAIContracts1.Organization.Usage.WebSearchCalls { get }
            var decisions: OpenAIContracts1.Organization.Usage.Decisions { get }
        }
    }
}

extension OpenAIContracts1.Organization.Usage: HTTP.Interface {}
