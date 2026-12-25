public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAI.API.Organization {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Health: Health.Interface, Sendable {
        public protocol Interface {
            var alerts: OpenAI.API.Organization.Health.Alerts { get }
            var alertRules: OpenAI.API.Organization.Health.AlertRules { get }
        }
    }
}

extension OpenAI.API.Organization.Health: HTTP.Interface {}
