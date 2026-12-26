public import OpenAI_Contracts_1
import OpenAI_Contracts_5
public import OpenAI_Types
public import OpenAI_Types_1

extension OpenAI.Path.Organization {
    public struct AuditLogs: Sendable {
        package let contract: OpenAIContracts.API
    }
}

extension OpenAI.Path.Organization {
    public var auditLogs: OpenAI.Path.Organization.AuditLogs { .init(contract: contract) }
}

extension OpenAI.Path.Organization.AuditLogs {
    public func list(
        effectiveAt: OpenAIContracts1.Organization.AuditLogs.Request.ListQuery.EffectiveAt? = nil,
        projectIds: [String]? = nil,
        eventTypes: [OpenAIContracts1.Organization.AuditLogs.Request.ListQuery.EventTypes]? = nil,
        actorIds: [String]? = nil,
        actorEmails: [String]? = nil,
        resourceIds: [String]? = nil,
        tenantOnly: Bool? = nil,
        limit: Int64? = nil,
        after: String? = nil,
        before: String? = nil
    ) async throws(OpenAI.Failure) -> OpenAI.ListAuditLogsResponse {
        try await self.contract.organization.auditLogs.list(
            OpenAIContracts1.Organization.AuditLogs.Request.ListQuery(
                effectiveAt: effectiveAt,
                projectIds: projectIds,
                eventTypes: eventTypes,
                actorIds: actorIds,
                actorEmails: actorEmails,
                resourceIds: resourceIds,
                tenantOnly: tenantOnly,
                limit: limit,
                after: after,
                before: before
            )
        )
    }
}
