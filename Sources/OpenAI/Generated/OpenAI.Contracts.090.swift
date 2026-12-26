import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Organization {
    public struct Certificate: Sendable {
        package let contract: OpenAIContracts.API
        package let certificateId: String
    }
}

extension OpenAI.Path.Organization {
    public func certificate(_ certificateId: String) -> OpenAI.Path.Organization.Certificate { .init(contract: contract, certificateId: certificateId) }
}

extension OpenAI.Path.Organization.Certificate {
    public func get(include: [String]? = nil) async throws(OpenAI.Failure) -> OpenAI.Certificate {
        try await self.contract.organization.certificates.get(certificateId: self.certificateId, OpenAIContracts1.Organization.Certificates.Request.GetQuery(include: include))
    }

    public func update(name: String? = nil) async throws(OpenAI.Failure) -> OpenAI.Certificate {
        try await self.contract.organization.certificates.update(certificateId: self.certificateId, OpenAIContracts1.Organization.Certificates.Request.Update(name: name))
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteCertificateResponse { try await self.contract.organization.certificates.delete(certificateId: self.certificateId) }
}
