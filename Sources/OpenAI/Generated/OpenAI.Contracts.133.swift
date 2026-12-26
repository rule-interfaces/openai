public import OpenAI_Contracts_2
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI.Path.Organization.WorkloadIdentityProvider {
    public struct WorkloadIdentityFederationRule: Sendable {
        package let contract: OpenAIContracts.API
        package let workloadIdentityProviderId: String
        package let workloadIdentityFederationRuleId: String
    }
}

extension OpenAI.Path.Organization.WorkloadIdentityProvider {
    public func workloadIdentityFederationRule(_ workloadIdentityFederationRuleId: String) -> OpenAI.Path.Organization.WorkloadIdentityProvider.WorkloadIdentityFederationRule {
        .init(contract: contract, workloadIdentityProviderId: workloadIdentityProviderId, workloadIdentityFederationRuleId: workloadIdentityFederationRuleId)
    }
}

extension OpenAI.Path.Organization.WorkloadIdentityProvider.WorkloadIdentityFederationRule {
    public func get() async throws(OpenAI.Failure) -> OpenAI.PlatformFederationRule {
        try await self.contract.organization.workloadIdentityProviders.federationRules.get(
            workloadIdentityProviderId: self.workloadIdentityProviderId,
            workloadIdentityFederationRuleId: self.workloadIdentityFederationRuleId
        )
    }

    public func update(
        name: String? = nil,
        description: String? = nil,
        attributeMatchers: [String: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.AttributeMatchers]? = nil,
        permissions: OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.Permissions? = nil,
        enabled: Bool? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.PlatformFederationRule {
        try await self.contract.organization.workloadIdentityProviders.federationRules.update(
            workloadIdentityProviderId: self.workloadIdentityProviderId,
            workloadIdentityFederationRuleId: self.workloadIdentityFederationRuleId,
            OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Request.Update(
                name: name,
                description: description,
                attributeMatchers: attributeMatchers,
                permissions: permissions,
                enabled: enabled
            )
        )
    }

    public func delete() async throws(OpenAI.Failure) -> OpenAI.PlatformFederationRuleDeletedResource {
        try await self.contract.organization.workloadIdentityProviders.federationRules.delete(
            workloadIdentityProviderId: self.workloadIdentityProviderId,
            workloadIdentityFederationRuleId: self.workloadIdentityFederationRuleId
        )
    }
}
