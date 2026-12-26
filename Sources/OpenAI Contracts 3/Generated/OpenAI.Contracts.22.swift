public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Live: Live.Interface, Sendable {
        public protocol Interface {
            var sessions: OpenAIContracts3.Live.Sessions { get }
        }
    }
}

extension OpenAIContracts3.Live: HTTP.Interface {}
