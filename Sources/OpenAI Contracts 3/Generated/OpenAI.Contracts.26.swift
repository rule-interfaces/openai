public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAIContracts3.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var roles: OpenAIContracts3.Projects.Groups.Roles { get }
        }
    }
}

extension OpenAIContracts3.Projects.Groups: HTTP.Interface {}
