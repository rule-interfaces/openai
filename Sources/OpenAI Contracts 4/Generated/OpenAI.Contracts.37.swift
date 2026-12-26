public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts4.Agents.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Outcomes: Outcomes.Interface, Sendable {
        public protocol Interface {
            var evaluations: OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations { get }
        }
    }
}

extension OpenAIContracts4.Agents.Sessions.Outcomes: HTTP.Interface {}
