public import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Organization {
    public struct WorkloadIdentityProvider: Sendable {
        package let contract: OpenAIContracts.API
        package let workloadIdentityProviderId: String
    }
}

extension OpenAI.Path.Organization {
    public func workloadIdentityProvider(_ workloadIdentityProviderId: String) -> OpenAI.Path.Organization.WorkloadIdentityProvider {
        .init(contract: contract, workloadIdentityProviderId: workloadIdentityProviderId)
    }
}

extension OpenAI.Path.Organization.WorkloadIdentityProvider {
    public func get() async throws(OpenAI.Failure) -> OpenAI.PlatformProvider {
        try await self.contract.organization.workloadIdentityProviders.get(workloadIdentityProviderId: self.workloadIdentityProviderId)
    }

    public func update(
        name: String? = nil,
        issuer: String? = nil,
        audience: String? = nil,
        verification: OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Update.Verification? = nil,
        description: String? = nil,
        attributeTransformations: [OpenAI.TransformationParam]? = nil,
        enabled: Bool? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.PlatformProvider {
        try await self.contract.organization.workloadIdentityProviders.update(
            workloadIdentityProviderId: self.workloadIdentityProviderId,
            OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Update(
                name: name,
                issuer: issuer,
                audience: audience,
                verification: verification,
                description: description,
                attributeTransformations: attributeTransformations,
                enabled: enabled
            )
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.PlatformProviderDeletedResource {
        try await self.contract.organization.workloadIdentityProviders.delete(workloadIdentityProviderId: self.workloadIdentityProviderId)
    }
}
