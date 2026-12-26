import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Organization.Certificates {
    public struct Activate: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization.Certificates {
    public var activate: OpenAI.Path.Organization.Certificates.Activate { .init(contract: contract) }
}

extension OpenAI.Path.Organization.Certificates.Activate {
    public func create(certificateIds: [String]) async throws(OpenAI.Failure) -> OpenAI.OrganizationCertificateActivationResponse {
        try await self.contract.organization.certificates.activate.create(OpenAIContracts1.Organization.Certificates.Activate.Request.Create(certificateIds: certificateIds))
    }
}
