public import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI.Path.Organization.WorkloadIdentityProvider {
    public struct FederationRules: Sendable {
        package let contract: OpenAIContracts.API
        package let workloadIdentityProviderId: String
    }
}

extension OpenAI.Path.Organization.WorkloadIdentityProvider {
    public var federationRules: OpenAI.Path.Organization.WorkloadIdentityProvider.FederationRules { .init(contract: contract, workloadIdentityProviderId: workloadIdentityProviderId) }
}

extension OpenAI.Path.Organization.WorkloadIdentityProvider.FederationRules {
    public func list(limit: Int64? = nil, order: String? = nil, after: String? = nil, serviceAccountId: String? = nil) async throws(OpenAI.Failure) -> OpenAI.PlatformFederationRuleListResource {
        try await self.contract.organization.workloadIdentityProviders.federationRules.list(
            workloadIdentityProviderId: self.workloadIdentityProviderId,
            OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.ListQuery(limit: limit, order: order, after: after, serviceAccountId: serviceAccountId)
        )
    }

    public func create(
        projectId: String,
        serviceAccountId: String,
        attributeMatchers: [String: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.AttributeMatchers],
        name: String? = nil,
        description: String? = nil,
        permissions: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.Permissions? = nil,
        enabled: Bool? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.PlatformFederationRule {
        try await self.contract.organization.workloadIdentityProviders.federationRules.create(
            workloadIdentityProviderId: self.workloadIdentityProviderId,
            OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Create(
                projectId: projectId,
                serviceAccountId: serviceAccountId,
                attributeMatchers: attributeMatchers,
                name: name,
                description: description,
                permissions: permissions,
                enabled: enabled
            )
        )
    }
}
