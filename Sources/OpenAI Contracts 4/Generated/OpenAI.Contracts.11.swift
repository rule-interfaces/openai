public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAIContracts4.Skills.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(skillId: String, version: String) async throws(OpenAI.Failure) -> String
        }
    }
}

extension OpenAIContracts4.Skills.Versions.Content: HTTP.Interface {}

extension OpenAIContracts4.Skills.Versions.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/skills"
        \.skillId
        "versions"
        \.version
        "content"
    }
}
