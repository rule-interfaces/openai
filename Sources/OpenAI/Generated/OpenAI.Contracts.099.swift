public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Organization.Project {
    public struct Certificates: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project {
    public var certificates: OpenAI.Path.Organization.Project.Certificates { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.Certificates {
    public func list(
        limit: Int64? = nil,
        after: String? = nil,
        order: OpenAIContracts1.Organization.Projects.Certificates.Request.ListQuery.Order? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ListProjectCertificatesResponse {
        try await self.contract.organization.projects.certificates.list(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.Certificates.Request.ListQuery(limit: limit, after: after, order: order)
        )
    }
}
