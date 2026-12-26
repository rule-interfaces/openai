import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Organization.Certificates {
    public struct Deactivate: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization.Certificates {
    public var deactivate: OpenAI.Path.Organization.Certificates.Deactivate { .init(contract: contract) }
}

extension OpenAI.Path.Organization.Certificates.Deactivate {
    public func create(certificateIds: [String]) async throws(OpenAI.Failure) -> OpenAI.OrganizationCertificateDeactivationResponse {
        try await self.contract.organization.certificates.deactivate.create(OpenAIContracts1.Organization.Certificates.Deactivate.Request.Create(certificateIds: certificateIds))
    }
}
