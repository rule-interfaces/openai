public import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAI.Path.Organization {
    public struct WorkloadIdentityProviders: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var workloadIdentityProviders: OpenAI.Path.Organization.WorkloadIdentityProviders { .init(contract: contract) }
}

extension OpenAI.Path.Organization.WorkloadIdentityProviders {
    public func list(limit: Int64? = nil, order: String? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.PlatformProviderListResource {
        try await self.contract.organization.workloadIdentityProviders.list(OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.ListQuery(limit: limit, order: order, after: after))
    }

    public func create(
        name: String,
        issuer: String,
        audience: String,
        verification: OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Create.Verification? = nil,
        description: String? = nil,
        attributeTransformations: [OpenAI.TransformationParam]? = nil,
        enabled: Bool? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.PlatformProvider {
        try await self.contract.organization.workloadIdentityProviders.create(
            OpenAIContracts2.Organization.WorkloadIdentityProviders.Request.Create(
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
}
