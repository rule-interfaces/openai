public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAI.API.Organization.Projects {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Health: Health.Interface, Sendable {
        public protocol Interface {
            var alerts: OpenAI.API.Organization.Projects.Health.Alerts { get }
            var alertRules: OpenAI.API.Organization.Projects.Health.AlertRules { get }
        }
    }
}

extension OpenAI.API.Organization.Projects.Health: HTTP.Interface {}
