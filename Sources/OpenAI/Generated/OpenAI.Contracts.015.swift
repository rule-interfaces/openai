public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: OpenAI.API.Chat.Completions { get }
        }
    }
}

extension OpenAI.API.Chat: HTTP.Interface {}
