public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAI.API.Projects {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var roles: OpenAI.API.Projects.Groups.Roles { get }
        }
    }
}

extension OpenAI.API.Projects.Groups: HTTP.Interface {}
