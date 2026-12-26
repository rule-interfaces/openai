public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chatkit: Chatkit.Interface, Sendable {
        public protocol Interface {
            var sessions: OpenAIContracts4.Chatkit.Sessions { get }
            var threads: OpenAIContracts4.Chatkit.Threads { get }
        }
    }
}

extension OpenAIContracts4.Chatkit: HTTP.Interface {}
