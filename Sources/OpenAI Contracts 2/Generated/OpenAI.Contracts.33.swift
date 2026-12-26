public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts2.Organization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Health: Health.Interface, Sendable {
        public protocol Interface {
            var alerts: OpenAIContracts2.Organization.Health.Alerts { get }
            var alertRules: OpenAIContracts2.Organization.Health.AlertRules { get }
        }
    }
}

extension OpenAIContracts2.Organization.Health: HTTP.Interface {}
