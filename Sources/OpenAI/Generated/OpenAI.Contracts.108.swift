public import HTTP
public import HTTP_Router_Interface
public import Interface

extension OpenAI.API.Projects {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var roles: OpenAI.API.Projects.Users.Roles { get }
        }
    }
}

extension OpenAI.API.Projects.Users: HTTP.Interface {}

extension OpenAI.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var groups: OpenAI.API.Projects.Groups { get }
            var roles: OpenAI.API.Projects.Roles { get }
            var users: OpenAI.API.Projects.Users { get }
        }
    }
}

extension OpenAI.API.Projects: HTTP.Interface {}
