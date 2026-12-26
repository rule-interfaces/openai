import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Organization.Project.Certificates {
    public struct Activate: Sendable {
        package let contract: OpenAIContracts.API
        package let projectId: String
    }
}

extension OpenAI.Path.Organization.Project.Certificates {
    public var activate: OpenAI.Path.Organization.Project.Certificates.Activate { .init(contract: contract, projectId: projectId) }
}

extension OpenAI.Path.Organization.Project.Certificates.Activate {
    public func create(certificateIds: [String]) async throws(OpenAI.Failure) -> OpenAI.OrganizationProjectCertificateActivationResponse {
        try await self.contract.organization.projects.certificates.activate.create(
            projectId: self.projectId,
            OpenAIContracts1.Organization.Projects.Certificates.Activate.Request.Create(certificateIds: certificateIds)
        )
    }
}
