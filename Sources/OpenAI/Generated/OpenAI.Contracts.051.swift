public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI.Path.Organization {
    public struct Certificates: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var certificates: OpenAI.Path.Organization.Certificates { .init(contract: contract) }
}

extension OpenAI.Path.Organization.Certificates {
    public func list(
        limit: Int64? = nil,
        after: String? = nil,
        order: OpenAIContracts1.Organization.Certificates.Request.ListQuery.Order? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ListCertificatesResponse {
        try await self.contract.organization.certificates.list(OpenAIContracts1.Organization.Certificates.Request.ListQuery(limit: limit, after: after, order: order))
    }

    public func create(certificate: String, name: String? = nil) async throws(OpenAI.Failure) -> OpenAI.Certificate {
        try await self.contract.organization.certificates.create(OpenAIContracts1.Organization.Certificates.Request.Create(certificate: certificate, name: name))
    }
}
