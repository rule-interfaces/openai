public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chatkit: Chatkit.Interface, Sendable {
        public protocol Interface {
            var sessions: OpenAI.API.Chatkit.Sessions { get }
            var threads: OpenAI.API.Chatkit.Threads { get }
        }
    }
}

extension OpenAI.API.Chatkit: HTTP.Interface {}
