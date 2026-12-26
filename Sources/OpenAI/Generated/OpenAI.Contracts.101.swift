import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Organization.Project.Certificates {
    public struct Deactivate: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project.Certificates {
    public var deactivate: OpenAI.Path.Organization.Project.Certificates.Deactivate { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.Certificates.Deactivate {
    public func create(certificateIds: [String]) async throws(OpenAI.Failure) -> OpenAI.OrganizationProjectCertificateDeactivationResponse {
        try await self.contract.organization.projects.certificates.deactivate.create(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.Certificates.Deactivate.Request.Create(certificateIds: certificateIds)
        )
    }
}
