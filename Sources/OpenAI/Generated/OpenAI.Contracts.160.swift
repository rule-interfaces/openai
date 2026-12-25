public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAI.API.Agents.Sessions {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Outcomes: Outcomes.Interface, Sendable {
        public protocol Interface {
            var evaluations: OpenAI.API.Agents.Sessions.Outcomes.Evaluations { get }
        }
    }
}

extension OpenAI.API.Agents.Sessions.Outcomes: HTTP.Interface {}
