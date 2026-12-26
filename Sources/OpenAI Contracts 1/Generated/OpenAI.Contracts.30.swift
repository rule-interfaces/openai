public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts1.Organization.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Health: Health.Interface, Sendable {
        public protocol Interface {
            var alerts: OpenAIContracts1.Organization.Projects.Health.Alerts { get }
            var alertRules: OpenAIContracts1.Organization.Projects.Health.AlertRules { get }
        }
    }
}

extension OpenAIContracts1.Organization.Projects.Health: HTTP.Interface {}
