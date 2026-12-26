public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var groups: OpenAIContracts3.Projects.Groups { get }
            var roles: OpenAIContracts3.Projects.Roles { get }
            var users: OpenAIContracts3.Projects.Users { get }
        }
    }
}

extension OpenAIContracts3.Projects: HTTP.Interface {}
