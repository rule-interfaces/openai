public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: OpenAIContracts2.Chat.Completions { get }
        }
    }
}

extension OpenAIContracts2.Chat: HTTP.Interface {}
