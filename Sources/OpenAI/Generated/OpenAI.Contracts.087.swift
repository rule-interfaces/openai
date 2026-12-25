public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAI.API.Organization {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var audioSpeeches: OpenAI.API.Organization.Usage.AudioSpeeches { get }
            var audioTranscriptions: OpenAI.API.Organization.Usage.AudioTranscriptions { get }
            var codeInterpreterSessions: OpenAI.API.Organization.Usage.CodeInterpreterSessions { get }
            var completions: OpenAI.API.Organization.Usage.Completions { get }
            var embeddings: OpenAI.API.Organization.Usage.Embeddings { get }
            var fileSearchCalls: OpenAI.API.Organization.Usage.FileSearchCalls { get }
            var images: OpenAI.API.Organization.Usage.Images { get }
            var moderations: OpenAI.API.Organization.Usage.Moderations { get }
            var vectorStores: OpenAI.API.Organization.Usage.VectorStores { get }
            var webSearchCalls: OpenAI.API.Organization.Usage.WebSearchCalls { get }
            var decisions: OpenAI.API.Organization.Usage.Decisions { get }
        }
    }
}

extension OpenAI.API.Organization.Usage: HTTP.Interface {}
