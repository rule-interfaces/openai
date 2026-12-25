extension OpenAI.Path {
    public struct Organization: Sendable {
        let contract: OpenAI.API
        public var adminApiKeys: OpenAI.Path.Organization.AdminApiKeys { .init(contract: contract) }
        public var auditLogs: OpenAI.Path.Organization.AuditLogs { .init(contract: contract) }
        public var certificates: OpenAI.Path.Organization.Certificates { .init(contract: contract) }
        public var costs: OpenAI.Path.Organization.Costs { .init(contract: contract) }
        public var dataRetention: OpenAI.Path.Organization.DataRetention { .init(contract: contract) }
        public var groups: OpenAI.Path.Organization.Groups { .init(contract: contract) }
        public var invites: OpenAI.Path.Organization.Invites { .init(contract: contract) }
        public var projects: OpenAI.Path.Organization.Projects { .init(contract: contract) }
        public var roles: OpenAI.Path.Organization.Roles { .init(contract: contract) }
        public var spendAlerts: OpenAI.Path.Organization.SpendAlerts { .init(contract: contract) }
        public var usage: OpenAI.Path.Organization.Usage { .init(contract: contract) }
        public var users: OpenAI.Path.Organization.Users { .init(contract: contract) }
        public var externalKeys: OpenAI.Path.Organization.ExternalKeys { .init(contract: contract) }
        public var textWatermarking: OpenAI.Path.Organization.TextWatermarking { .init(contract: contract) }
        public var serviceTierSettings: OpenAI.Path.Organization.ServiceTierSettings { .init(contract: contract) }
        public var apiKeySettings: OpenAI.Path.Organization.ApiKeySettings { .init(contract: contract) }
        public var workloadIdentityProviders: OpenAI.Path.Organization.WorkloadIdentityProviders { .init(contract: contract) }
        public var externalStorage: OpenAI.Path.Organization.ExternalStorage { .init(contract: contract) }
        public var spendLimit: OpenAI.Path.Organization.SpendLimit { .init(contract: contract) }
        public var apiKeyExpiryPolicy: OpenAI.Path.Organization.ApiKeyExpiryPolicy { .init(contract: contract) }
        public var health: OpenAI.Path.Organization.Health { .init(contract: contract) }
        public var webhookEndpoints: OpenAI.Path.Organization.WebhookEndpoints { .init(contract: contract) }
        public var webhookEventTypes: OpenAI.Path.Organization.WebhookEventTypes { .init(contract: contract) }
        public func key(_ keyId: String) -> OpenAI.Path.Organization.Key { .init(contract: contract, keyId: keyId) }
        public func certificate(_ certificateId: String) -> OpenAI.Path.Organization.Certificate { .init(contract: contract, certificateId: certificateId) }
        public func group(_ groupId: String) -> OpenAI.Path.Organization.Group { .init(contract: contract, groupId: groupId) }
        public func invite(_ inviteId: String) -> OpenAI.Path.Organization.Invite { .init(contract: contract, inviteId: inviteId) }
        public func project(_ projectId: String) -> OpenAI.Path.Organization.Project { .init(contract: contract, projectId: projectId) }
        public func role(_ roleId: String) -> OpenAI.Path.Organization.Role { .init(contract: contract, roleId: roleId) }
        public func alert(_ alertId: String) -> OpenAI.Path.Organization.Alert { .init(contract: contract, alertId: alertId) }
        public func user(_ userId: String) -> OpenAI.Path.Organization.User { .init(contract: contract, userId: userId) }
        public func externalKey(_ externalKeyId: String) -> OpenAI.Path.Organization.ExternalKey { .init(contract: contract, externalKeyId: externalKeyId) }
        public func workloadIdentityProvider(_ workloadIdentityProviderId: String) -> OpenAI.Path.Organization.WorkloadIdentityProvider {
            .init(contract: contract, workloadIdentityProviderId: workloadIdentityProviderId)
        }
        public func externalStorage(_ externalStorageId: String) -> OpenAI.Path.Organization.ExternalStorageStep { .init(contract: contract, externalStorageId: externalStorageId) }
        public func webhookEndpoint(_ webhookEndpointId: String) -> OpenAI.Path.Organization.WebhookEndpoint { .init(contract: contract, webhookEndpointId: webhookEndpointId) }
        public func get() async throws(OpenAI.Failure) -> OpenAI.TypedOrganizationResource { try await self.contract.organization.get() }
        public func update(title: String? = nil, description: String? = nil) async throws(OpenAI.Failure) -> OpenAI.TypedOrganizationResource {
            try await self.contract.organization.update(OpenAI.API.Organization.Request.Update(title: title, description: description))
        }

        public struct AdminApiKeys: Sendable {
            let contract: OpenAI.API
            public func list(after: String? = nil, order: OpenAI.API.Organization.AdminApiKeys.Request.ListQuery.Order? = nil, limit: Int64? = nil) async throws(OpenAI.Failure) -> OpenAI.ApiKeyList {
                try await self.contract.organization.adminApiKeys.list(OpenAI.API.Organization.AdminApiKeys.Request.ListQuery(after: after, order: order, limit: limit))
            }
            public func create(name: String, expiresInSeconds: Int64? = nil) async throws(OpenAI.Failure) -> OpenAI.AdminApiKeyCreateResponse {
                try await self.contract.organization.adminApiKeys.create(OpenAI.API.Organization.AdminApiKeys.Request.Create(name: name, expiresInSeconds: expiresInSeconds))
            }
        }

        public struct AuditLogs: Sendable {
            let contract: OpenAI.API
            public func list(
                effectiveAt: OpenAI.API.Organization.AuditLogs.Request.ListQuery.EffectiveAt? = nil,
                projectIds: [String]? = nil,
                eventTypes: [OpenAI.API.Organization.AuditLogs.Request.ListQuery.EventTypes]? = nil,
                actorIds: [String]? = nil,
                actorEmails: [String]? = nil,
                resourceIds: [String]? = nil,
                tenantOnly: Bool? = nil,
                limit: Int64? = nil,
                after: String? = nil,
                before: String? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ListAuditLogsResponse {
                try await self.contract.organization.auditLogs.list(
                    OpenAI.API.Organization.AuditLogs.Request.ListQuery(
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

        public struct Certificates: Sendable {
            let contract: OpenAI.API
            public var activate: OpenAI.Path.Organization.Certificates.Activate { .init(contract: contract) }
            public var deactivate: OpenAI.Path.Organization.Certificates.Deactivate { .init(contract: contract) }
            public func list(
                limit: Int64? = nil,
                after: String? = nil,
                order: OpenAI.API.Organization.Certificates.Request.ListQuery.Order? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ListCertificatesResponse {
                try await self.contract.organization.certificates.list(OpenAI.API.Organization.Certificates.Request.ListQuery(limit: limit, after: after, order: order))
            }
            public func create(certificate: String, name: String? = nil) async throws(OpenAI.Failure) -> OpenAI.Certificate {
                try await self.contract.organization.certificates.create(OpenAI.API.Organization.Certificates.Request.Create(certificate: certificate, name: name))
            }

            public struct Activate: Sendable {
                let contract: OpenAI.API
                public func create(certificateIds: [String]) async throws(OpenAI.Failure) -> OpenAI.OrganizationCertificateActivationResponse {
                    try await self.contract.organization.certificates.activate.create(OpenAI.API.Organization.Certificates.Activate.Request.Create(certificateIds: certificateIds))
                }
            }

            public struct Deactivate: Sendable {
                let contract: OpenAI.API
                public func create(certificateIds: [String]) async throws(OpenAI.Failure) -> OpenAI.OrganizationCertificateDeactivationResponse {
                    try await self.contract.organization.certificates.deactivate.create(OpenAI.API.Organization.Certificates.Deactivate.Request.Create(certificateIds: certificateIds))
                }
            }
        }

        public struct Costs: Sendable {
            let contract: OpenAI.API
            public func get(
                startTime: Int64,
                endTime: Int64? = nil,
                bucketWidth: String? = nil,
                projectIds: [String]? = nil,
                apiKeyIds: [String]? = nil,
                lineItems: [String]? = nil,
                groupBy: [OpenAI.API.Organization.Costs.Request.GetQuery.GroupBy]? = nil,
                modelFamilies: OpenAI.API.Organization.Costs.Request.GetQuery.ModelFamilies? = nil,
                apiSource: OpenAI.API.Organization.Costs.Request.GetQuery.ApiSource? = nil,
                limit: Int64? = nil,
                page: String? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.PublicOrganizationCostsResource {
                try await self.contract.organization.costs.get(
                    OpenAI.API.Organization.Costs.Request.GetQuery(
                        startTime: startTime,
                        endTime: endTime,
                        bucketWidth: bucketWidth,
                        projectIds: projectIds,
                        apiKeyIds: apiKeyIds,
                        lineItems: lineItems,
                        groupBy: groupBy,
                        modelFamilies: modelFamilies,
                        apiSource: apiSource,
                        limit: limit,
                        page: page
                    )
                )
            }
        }

        public struct DataRetention: Sendable {
            let contract: OpenAI.API
            public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationDataRetention { try await self.contract.organization.dataRetention.get() }
            public func update(retentionType: OpenAI.API.Organization.DataRetention.Request.Update.RetentionType) async throws(OpenAI.Failure) -> OpenAI.OrganizationDataRetention {
                try await self.contract.organization.dataRetention.update(OpenAI.API.Organization.DataRetention.Request.Update(retentionType: retentionType))
            }
        }

        public struct Groups: Sendable {
            let contract: OpenAI.API
            public func list(limit: Int64? = nil, after: String? = nil, order: OpenAI.API.Organization.Groups.Request.ListQuery.Order? = nil) async throws(OpenAI.Failure) -> OpenAI.GroupListResource {
                try await self.contract.organization.groups.list(OpenAI.API.Organization.Groups.Request.ListQuery(limit: limit, after: after, order: order))
            }
            public func create(name: String) async throws(OpenAI.Failure) -> OpenAI.GroupResponse {
                try await self.contract.organization.groups.create(OpenAI.API.Organization.Groups.Request.Create(name: name))
            }
        }

        public struct Invites: Sendable {
            let contract: OpenAI.API
            public func list(limit: Int64? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.InviteListResponse {
                try await self.contract.organization.invites.list(OpenAI.API.Organization.Invites.Request.ListQuery(limit: limit, after: after))
            }
            public func create(
                email: String,
                role: OpenAI.API.Organization.Invites.Request.Create.Role,
                projects: [OpenAI.API.Organization.Invites.Request.Create.Projects]? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.Invite {
                try await self.contract.organization.invites.create(OpenAI.API.Organization.Invites.Request.Create(email: email, role: role, projects: projects))
            }
        }

        public struct Projects: Sendable {
            let contract: OpenAI.API
            public func list(limit: Int64? = nil, after: String? = nil, includeArchived: Bool? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectListResponse {
                try await self.contract.organization.projects.list(OpenAI.API.Organization.Projects.Request.ListQuery(limit: limit, after: after, includeArchived: includeArchived))
            }
            public func create(
                name: String,
                geography: String? = nil,
                residency: OpenAI.API.Organization.Projects.Request.Create.Residency? = nil,
                externalKeyId: String? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.Project {
                try await self.contract.organization.projects.create(
                    OpenAI.API.Organization.Projects.Request.Create(name: name, geography: geography, residency: residency, externalKeyId: externalKeyId)
                )
            }
        }

        public struct Roles: Sendable {
            let contract: OpenAI.API
            public func list(
                limit: Int64? = nil,
                after: String? = nil,
                order: OpenAI.API.Organization.Roles.Request.ListQuery.Order? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.PublicRoleListResource {
                try await self.contract.organization.roles.list(OpenAI.API.Organization.Roles.Request.ListQuery(limit: limit, after: after, order: order))
            }
            public func create(roleName: String, permissions: [String], description: String? = nil) async throws(OpenAI.Failure) -> OpenAI.Role {
                try await self.contract.organization.roles.create(OpenAI.API.Organization.Roles.Request.Create(roleName: roleName, permissions: permissions, description: description))
            }
        }

        public struct SpendAlerts: Sendable {
            let contract: OpenAI.API
            public func list(
                limit: Int64? = nil,
                order: OpenAI.API.Organization.SpendAlerts.Request.ListQuery.Order? = nil,
                after: String? = nil,
                before: String? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendAlertListResource {
                try await self.contract.organization.spendAlerts.list(OpenAI.API.Organization.SpendAlerts.Request.ListQuery(limit: limit, order: order, after: after, before: before))
            }
            public func create(
                thresholdAmount: Int64,
                currency: String,
                interval: String,
                notificationChannel: OpenAI.SpendAlertNotificationChannel
            ) async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendAlert {
                try await self.contract.organization.spendAlerts.create(
                    OpenAI.API.Organization.SpendAlerts.Request.Create(thresholdAmount: thresholdAmount, currency: currency, interval: interval, notificationChannel: notificationChannel)
                )
            }
        }

        public struct Usage: Sendable {
            let contract: OpenAI.API
            public var audioSpeeches: OpenAI.Path.Organization.Usage.AudioSpeeches { .init(contract: contract) }
            public var audioTranscriptions: OpenAI.Path.Organization.Usage.AudioTranscriptions { .init(contract: contract) }
            public var codeInterpreterSessions: OpenAI.Path.Organization.Usage.CodeInterpreterSessions { .init(contract: contract) }
            public var completions: OpenAI.Path.Organization.Usage.Completions { .init(contract: contract) }
            public var embeddings: OpenAI.Path.Organization.Usage.Embeddings { .init(contract: contract) }
            public var fileSearchCalls: OpenAI.Path.Organization.Usage.FileSearchCalls { .init(contract: contract) }
            public var images: OpenAI.Path.Organization.Usage.Images { .init(contract: contract) }
            public var moderations: OpenAI.Path.Organization.Usage.Moderations { .init(contract: contract) }
            public var vectorStores: OpenAI.Path.Organization.Usage.VectorStores { .init(contract: contract) }
            public var webSearchCalls: OpenAI.Path.Organization.Usage.WebSearchCalls { .init(contract: contract) }
            public var decisions: OpenAI.Path.Organization.Usage.Decisions { .init(contract: contract) }

            public struct AudioSpeeches: Sendable {
                let contract: OpenAI.API
                public func get(
                    startTime: Int64,
                    endTime: Int64? = nil,
                    bucketWidth: OpenAI.API.Organization.Usage.AudioSpeeches.Request.GetQuery.BucketWidth? = nil,
                    projectIds: [String]? = nil,
                    userIds: [String]? = nil,
                    apiKeyIds: [String]? = nil,
                    models: [String]? = nil,
                    groupBy: [OpenAI.API.Organization.Usage.AudioSpeeches.Request.GetQuery.GroupBy]? = nil,
                    limit: Int64? = nil,
                    page: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.UsageResponse {
                    try await self.contract.organization.usage.audioSpeeches.get(
                        OpenAI.API.Organization.Usage.AudioSpeeches.Request.GetQuery(
                            startTime: startTime,
                            endTime: endTime,
                            bucketWidth: bucketWidth,
                            projectIds: projectIds,
                            userIds: userIds,
                            apiKeyIds: apiKeyIds,
                            models: models,
                            groupBy: groupBy,
                            limit: limit,
                            page: page
                        )
                    )
                }
            }

            public struct AudioTranscriptions: Sendable {
                let contract: OpenAI.API
                public func get(
                    startTime: Int64,
                    endTime: Int64? = nil,
                    bucketWidth: OpenAI.API.Organization.Usage.AudioTranscriptions.Request.GetQuery.BucketWidth? = nil,
                    projectIds: [String]? = nil,
                    userIds: [String]? = nil,
                    apiKeyIds: [String]? = nil,
                    models: [String]? = nil,
                    groupBy: [OpenAI.API.Organization.Usage.AudioTranscriptions.Request.GetQuery.GroupBy]? = nil,
                    limit: Int64? = nil,
                    page: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.UsageResponse {
                    try await self.contract.organization.usage.audioTranscriptions.get(
                        OpenAI.API.Organization.Usage.AudioTranscriptions.Request.GetQuery(
                            startTime: startTime,
                            endTime: endTime,
                            bucketWidth: bucketWidth,
                            projectIds: projectIds,
                            userIds: userIds,
                            apiKeyIds: apiKeyIds,
                            models: models,
                            groupBy: groupBy,
                            limit: limit,
                            page: page
                        )
                    )
                }
            }

            public struct CodeInterpreterSessions: Sendable {
                let contract: OpenAI.API
                public func get(
                    startTime: Int64,
                    endTime: Int64? = nil,
                    bucketWidth: OpenAI.API.Organization.Usage.CodeInterpreterSessions.Request.GetQuery.BucketWidth? = nil,
                    projectIds: [String]? = nil,
                    groupBy: [String]? = nil,
                    limit: Int64? = nil,
                    page: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.UsageResponse {
                    try await self.contract.organization.usage.codeInterpreterSessions.get(
                        OpenAI.API.Organization.Usage.CodeInterpreterSessions.Request.GetQuery(
                            startTime: startTime,
                            endTime: endTime,
                            bucketWidth: bucketWidth,
                            projectIds: projectIds,
                            groupBy: groupBy,
                            limit: limit,
                            page: page
                        )
                    )
                }
            }

            public struct Completions: Sendable {
                let contract: OpenAI.API
                public func get(
                    startTime: Int64,
                    endTime: Int64? = nil,
                    bucketWidth: OpenAI.API.Organization.Usage.Completions.Request.GetQuery.BucketWidth? = nil,
                    projectIds: [String]? = nil,
                    userIds: [String]? = nil,
                    apiKeyIds: [String]? = nil,
                    models: [String]? = nil,
                    batch: Bool? = nil,
                    apiSource: OpenAI.API.Organization.Usage.Completions.Request.GetQuery.ApiSource? = nil,
                    groupBy: [OpenAI.API.Organization.Usage.Completions.Request.GetQuery.GroupBy]? = nil,
                    limit: Int64? = nil,
                    page: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.UsageResponse {
                    try await self.contract.organization.usage.completions.get(
                        OpenAI.API.Organization.Usage.Completions.Request.GetQuery(
                            startTime: startTime,
                            endTime: endTime,
                            bucketWidth: bucketWidth,
                            projectIds: projectIds,
                            userIds: userIds,
                            apiKeyIds: apiKeyIds,
                            models: models,
                            batch: batch,
                            apiSource: apiSource,
                            groupBy: groupBy,
                            limit: limit,
                            page: page
                        )
                    )
                }
            }

            public struct Embeddings: Sendable {
                let contract: OpenAI.API
                public func get(
                    startTime: Int64,
                    endTime: Int64? = nil,
                    bucketWidth: OpenAI.API.Organization.Usage.Embeddings.Request.GetQuery.BucketWidth? = nil,
                    projectIds: [String]? = nil,
                    userIds: [String]? = nil,
                    apiKeyIds: [String]? = nil,
                    models: [String]? = nil,
                    groupBy: [OpenAI.API.Organization.Usage.Embeddings.Request.GetQuery.GroupBy]? = nil,
                    limit: Int64? = nil,
                    page: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.UsageResponse {
                    try await self.contract.organization.usage.embeddings.get(
                        OpenAI.API.Organization.Usage.Embeddings.Request.GetQuery(
                            startTime: startTime,
                            endTime: endTime,
                            bucketWidth: bucketWidth,
                            projectIds: projectIds,
                            userIds: userIds,
                            apiKeyIds: apiKeyIds,
                            models: models,
                            groupBy: groupBy,
                            limit: limit,
                            page: page
                        )
                    )
                }
            }

            public struct FileSearchCalls: Sendable {
                let contract: OpenAI.API
                public func get(
                    startTime: Int64,
                    endTime: Int64? = nil,
                    bucketWidth: OpenAI.API.Organization.Usage.FileSearchCalls.Request.GetQuery.BucketWidth? = nil,
                    projectIds: [String]? = nil,
                    userIds: [String]? = nil,
                    apiKeyIds: [String]? = nil,
                    vectorStoreIds: [String]? = nil,
                    groupBy: [OpenAI.API.Organization.Usage.FileSearchCalls.Request.GetQuery.GroupBy]? = nil,
                    limit: Int64? = nil,
                    page: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.UsageResponse {
                    try await self.contract.organization.usage.fileSearchCalls.get(
                        OpenAI.API.Organization.Usage.FileSearchCalls.Request.GetQuery(
                            startTime: startTime,
                            endTime: endTime,
                            bucketWidth: bucketWidth,
                            projectIds: projectIds,
                            userIds: userIds,
                            apiKeyIds: apiKeyIds,
                            vectorStoreIds: vectorStoreIds,
                            groupBy: groupBy,
                            limit: limit,
                            page: page
                        )
                    )
                }
            }

            public struct Images: Sendable {
                let contract: OpenAI.API
                public func get(
                    startTime: Int64,
                    endTime: Int64? = nil,
                    bucketWidth: OpenAI.API.Organization.Usage.Images.Request.GetQuery.BucketWidth? = nil,
                    sources: [OpenAI.API.Organization.Usage.Images.Request.GetQuery.Sources]? = nil,
                    sizes: [OpenAI.API.Organization.Usage.Images.Request.GetQuery.Sizes]? = nil,
                    projectIds: [String]? = nil,
                    userIds: [String]? = nil,
                    apiKeyIds: [String]? = nil,
                    models: [String]? = nil,
                    groupBy: [OpenAI.API.Organization.Usage.Images.Request.GetQuery.GroupBy]? = nil,
                    limit: Int64? = nil,
                    page: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.UsageResponse {
                    try await self.contract.organization.usage.images.get(
                        OpenAI.API.Organization.Usage.Images.Request.GetQuery(
                            startTime: startTime,
                            endTime: endTime,
                            bucketWidth: bucketWidth,
                            sources: sources,
                            sizes: sizes,
                            projectIds: projectIds,
                            userIds: userIds,
                            apiKeyIds: apiKeyIds,
                            models: models,
                            groupBy: groupBy,
                            limit: limit,
                            page: page
                        )
                    )
                }
            }

            public struct Moderations: Sendable {
                let contract: OpenAI.API
                public func get(
                    startTime: Int64,
                    endTime: Int64? = nil,
                    bucketWidth: OpenAI.API.Organization.Usage.Moderations.Request.GetQuery.BucketWidth? = nil,
                    projectIds: [String]? = nil,
                    userIds: [String]? = nil,
                    apiKeyIds: [String]? = nil,
                    models: [String]? = nil,
                    groupBy: [OpenAI.API.Organization.Usage.Moderations.Request.GetQuery.GroupBy]? = nil,
                    limit: Int64? = nil,
                    page: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.UsageResponse {
                    try await self.contract.organization.usage.moderations.get(
                        OpenAI.API.Organization.Usage.Moderations.Request.GetQuery(
                            startTime: startTime,
                            endTime: endTime,
                            bucketWidth: bucketWidth,
                            projectIds: projectIds,
                            userIds: userIds,
                            apiKeyIds: apiKeyIds,
                            models: models,
                            groupBy: groupBy,
                            limit: limit,
                            page: page
                        )
                    )
                }
            }

            public struct VectorStores: Sendable {
                let contract: OpenAI.API
                public func get(
                    startTime: Int64,
                    endTime: Int64? = nil,
                    bucketWidth: OpenAI.API.Organization.Usage.VectorStores.Request.GetQuery.BucketWidth? = nil,
                    projectIds: [String]? = nil,
                    groupBy: [String]? = nil,
                    limit: Int64? = nil,
                    page: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.UsageResponse {
                    try await self.contract.organization.usage.vectorStores.get(
                        OpenAI.API.Organization.Usage.VectorStores.Request.GetQuery(
                            startTime: startTime,
                            endTime: endTime,
                            bucketWidth: bucketWidth,
                            projectIds: projectIds,
                            groupBy: groupBy,
                            limit: limit,
                            page: page
                        )
                    )
                }
            }

            public struct WebSearchCalls: Sendable {
                let contract: OpenAI.API
                public func get(
                    startTime: Int64,
                    endTime: Int64? = nil,
                    bucketWidth: OpenAI.API.Organization.Usage.WebSearchCalls.Request.GetQuery.BucketWidth? = nil,
                    projectIds: [String]? = nil,
                    userIds: [String]? = nil,
                    apiKeyIds: [String]? = nil,
                    models: [String]? = nil,
                    contextLevels: [OpenAI.API.Organization.Usage.WebSearchCalls.Request.GetQuery.ContextLevels]? = nil,
                    groupBy: [OpenAI.API.Organization.Usage.WebSearchCalls.Request.GetQuery.GroupBy]? = nil,
                    limit: Int64? = nil,
                    page: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.UsageResponse {
                    try await self.contract.organization.usage.webSearchCalls.get(
                        OpenAI.API.Organization.Usage.WebSearchCalls.Request.GetQuery(
                            startTime: startTime,
                            endTime: endTime,
                            bucketWidth: bucketWidth,
                            projectIds: projectIds,
                            userIds: userIds,
                            apiKeyIds: apiKeyIds,
                            models: models,
                            contextLevels: contextLevels,
                            groupBy: groupBy,
                            limit: limit,
                            page: page
                        )
                    )
                }
            }

            public struct Decisions: Sendable {
                let contract: OpenAI.API
                public func get(
                    startTime: Int64,
                    endTime: Int64? = nil,
                    bucketWidth: OpenAI.API.Organization.Usage.Decisions.Request.GetQuery.BucketWidth? = nil,
                    limit: Int64? = nil,
                    page: String? = nil,
                    projectIds: [String]? = nil,
                    groupBy: [OpenAI.API.Organization.Usage.Decisions.Request.GetQuery.GroupBy]? = nil,
                    userIds: [String]? = nil,
                    apiKeyIds: [String]? = nil,
                    models: [String]? = nil,
                    batch: Bool? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.PublicDecisionsUsageResponseResource {
                    try await self.contract.organization.usage.decisions.get(
                        OpenAI.API.Organization.Usage.Decisions.Request.GetQuery(
                            startTime: startTime,
                            endTime: endTime,
                            bucketWidth: bucketWidth,
                            limit: limit,
                            page: page,
                            projectIds: projectIds,
                            groupBy: groupBy,
                            userIds: userIds,
                            apiKeyIds: apiKeyIds,
                            models: models,
                            batch: batch
                        )
                    )
                }
            }
        }

        public struct Users: Sendable {
            let contract: OpenAI.API
            public func list(limit: Int64? = nil, after: String? = nil, emails: [String]? = nil) async throws(OpenAI.Failure) -> OpenAI.UserListResponse {
                try await self.contract.organization.users.list(OpenAI.API.Organization.Users.Request.ListQuery(limit: limit, after: after, emails: emails))
            }
        }

        public struct ExternalKeys: Sendable {
            let contract: OpenAI.API
            public func list(
                limit: Int64? = nil,
                order: OpenAI.API.Organization.ExternalKeys.Request.ListQuery.Order? = nil,
                after: String? = nil,
                purpose: OpenAI.API.Organization.ExternalKeys.Request.ListQuery.Purpose? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ListExternalKeysResource {
                try await self.contract.organization.externalKeys.list(OpenAI.API.Organization.ExternalKeys.Request.ListQuery(limit: limit, order: order, after: after, purpose: purpose))
            }
            public func create(_ request: OpenAI.V1OrganizationExternalKeysPostRequest) async throws(OpenAI.Failure) -> OpenAI.ExternalKeyResource {
                try await self.contract.organization.externalKeys.create(request)
            }
        }

        public struct TextWatermarking: Sendable {
            let contract: OpenAI.API
            public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationTextWatermarkingResource { try await self.contract.organization.textWatermarking.get() }
            public func update(enabledModelIds: [String]? = nil) async throws(OpenAI.Failure) -> OpenAI.OrganizationTextWatermarkingResource {
                try await self.contract.organization.textWatermarking.update(OpenAI.API.Organization.TextWatermarking.Request.Update(enabledModelIds: enabledModelIds))
            }
        }

        public struct ServiceTierSettings: Sendable {
            let contract: OpenAI.API
            public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationServiceTierSettingsResource { try await self.contract.organization.serviceTierSettings.get() }
            public func update(enabledTiers: OpenAI.API.Organization.ServiceTierSettings.Request.Update.EnabledTiers) async throws(OpenAI.Failure) -> OpenAI.OrganizationServiceTierSettingsResource {
                try await self.contract.organization.serviceTierSettings.update(OpenAI.API.Organization.ServiceTierSettings.Request.Update(enabledTiers: enabledTiers))
            }
        }

        public struct ApiKeySettings: Sendable {
            let contract: OpenAI.API
            public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationApiKeySettingsResource { try await self.contract.organization.apiKeySettings.get() }
            public func update(creation: OpenAI.ApiKeyCreationSettingsInputParam) async throws(OpenAI.Failure) -> OpenAI.OrganizationApiKeySettingsResource {
                try await self.contract.organization.apiKeySettings.update(OpenAI.API.Organization.ApiKeySettings.Request.Update(creation: creation))
            }
        }

        public struct WorkloadIdentityProviders: Sendable {
            let contract: OpenAI.API
            public func list(limit: Int64? = nil, order: String? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.PlatformProviderListResource {
                try await self.contract.organization.workloadIdentityProviders.list(OpenAI.API.Organization.WorkloadIdentityProviders.Request.ListQuery(limit: limit, order: order, after: after))
            }
            public func create(
                name: String,
                type: String,
                issuer: String,
                audience: String,
                verification: OpenAI.API.Organization.WorkloadIdentityProviders.Request.Create.Verification? = nil,
                description: String? = nil,
                attributeTransformations: [OpenAI.TransformationParam]? = nil,
                enabled: Bool? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.PlatformProvider {
                try await self.contract.organization.workloadIdentityProviders.create(
                    OpenAI.API.Organization.WorkloadIdentityProviders.Request.Create(
                        name: name,
                        type: type,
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

        public struct ExternalStorage: Sendable {
            let contract: OpenAI.API
            public func list(
                projectId: String? = nil,
                after: String? = nil,
                order: OpenAI.API.Organization.ExternalStorage.Request.ListQuery.Order? = nil,
                limit: Int64? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.ExternalStorageListResource {
                try await self.contract.organization.externalStorage.list(OpenAI.API.Organization.ExternalStorage.Request.ListQuery(projectId: projectId, after: after, order: order, limit: limit))
            }
            public func create(projectId: String, provider: OpenAI.API.Organization.ExternalStorage.Request.Create.Provider) async throws(OpenAI.Failure) -> OpenAI.ExternalStorageCreateResource {
                try await self.contract.organization.externalStorage.create(OpenAI.API.Organization.ExternalStorage.Request.Create(projectId: projectId, provider: provider))
            }
        }

        public struct SpendLimit: Sendable {
            let contract: OpenAI.API
            public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendLimitResource { try await self.contract.organization.spendLimit.get() }
            public func update(
                thresholdAmount: Int64,
                currency: String,
                interval: String,
                notificationChannel: OpenAI.SpendLimitEmailNotificationChannelParams? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendLimitResource {
                try await self.contract.organization.spendLimit.update(
                    OpenAI.API.Organization.SpendLimit.Request.Update(thresholdAmount: thresholdAmount, currency: currency, interval: interval, notificationChannel: notificationChannel)
                )
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendLimitDeletedResource { try await self.contract.organization.spendLimit.delete() }
        }

        public struct ApiKeyExpiryPolicy: Sendable {
            let contract: OpenAI.API
            public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationApiKeyExpiryPolicyResource { try await self.contract.organization.apiKeyExpiryPolicy.get() }
        }

        public struct Health: Sendable {
            let contract: OpenAI.API
            public var alerts: OpenAI.Path.Organization.Health.Alerts { .init(contract: contract) }
            public var alertRules: OpenAI.Path.Organization.Health.AlertRules { .init(contract: contract) }
            public func alert(_ alertId: String) -> OpenAI.Path.Organization.Health.Alert { .init(contract: contract, alertId: alertId) }
            public func alertRule(_ alertRuleId: String) -> OpenAI.Path.Organization.Health.AlertRule { .init(contract: contract, alertRuleId: alertRuleId) }

            public struct Alerts: Sendable {
                let contract: OpenAI.API
            }

            public struct AlertRules: Sendable {
                let contract: OpenAI.API
                public func get(
                    type: OpenAI.API.Organization.Health.AlertRules.Request.GetQueryQuery.TypeValue? = nil,
                    enabled: Bool? = nil,
                    limit: Int64? = nil,
                    page: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRulePageResource {
                    try await self.contract.organization.health.alertRules.get(OpenAI.API.Organization.Health.AlertRules.Request.GetQueryQuery(type: type, enabled: enabled, limit: limit, page: page))
                }
                public func create(
                    name: String,
                    condition: OpenAI.API.Organization.Health.AlertRules.Request.Create.Condition,
                    enabled: Bool? = nil,
                    filters: OpenAI.AlertRuleFiltersParams? = nil,
                    notifications: OpenAI.AlertRuleNotificationsParams? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRuleResource {
                    try await self.contract.organization.health.alertRules.create(
                        OpenAI.API.Organization.Health.AlertRules.Request.Create(name: name, condition: condition, enabled: enabled, filters: filters, notifications: notifications)
                    )
                }
            }

            public struct Alert: Sendable {
                let contract: OpenAI.API
                let alertId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.HealthAlertResource { try await self.contract.organization.health.alerts.get(alertId: self.alertId) }
            }

            public struct AlertRule: Sendable {
                let contract: OpenAI.API
                let alertRuleId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.HealthAlertRuleResource { try await self.contract.organization.health.alertRules.get(alertRuleId: self.alertRuleId) }
                public func update(
                    expectedVersion: Int64,
                    name: String? = nil,
                    enabled: Bool? = nil,
                    condition: OpenAI.API.Organization.Health.AlertRules.Request.Update.Condition? = nil,
                    filters: OpenAI.AlertRuleFiltersParams? = nil,
                    notifications: OpenAI.UpdateAlertRuleNotificationsParams? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRuleResource {
                    try await self.contract.organization.health.alertRules.update(
                        alertRuleId: self.alertRuleId,
                        OpenAI.API.Organization.Health.AlertRules.Request.Update(
                            expectedVersion: expectedVersion,
                            name: name,
                            enabled: enabled,
                            condition: condition,
                            filters: filters,
                            notifications: notifications
                        )
                    )
                }
                public func delete(expectedVersion: Int64) async throws(OpenAI.Failure) -> OpenAI.DeletedHealthAlertRuleResource {
                    try await self.contract.organization.health.alertRules.delete(
                        alertRuleId: self.alertRuleId,
                        OpenAI.API.Organization.Health.AlertRules.Request.DeleteQuery(expectedVersion: expectedVersion)
                    )
                }
            }
        }

        public struct WebhookEndpoints: Sendable {
            let contract: OpenAI.API
            public func list(
                limit: Int64? = nil,
                after: String? = nil,
                order: OpenAI.API.Organization.WebhookEndpoints.Request.ListQuery.Order? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointListResource {
                try await self.contract.organization.webhookEndpoints.list(OpenAI.API.Organization.WebhookEndpoints.Request.ListQuery(limit: limit, after: after, order: order))
            }
            public func create(name: String, url: String, eventTypes: [String]) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointWithSecretResource {
                try await self.contract.organization.webhookEndpoints.create(OpenAI.API.Organization.WebhookEndpoints.Request.Create(name: name, url: url, eventTypes: eventTypes))
            }
        }

        public struct WebhookEventTypes: Sendable {
            let contract: OpenAI.API
            public func list() async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEventTypeListResource { try await self.contract.organization.webhookEventTypes.list() }
        }

        public struct Key: Sendable {
            let contract: OpenAI.API
            let keyId: String
            public func get() async throws(OpenAI.Failure) -> OpenAI.AdminApiKey { try await self.contract.organization.adminApiKeys.get(keyId: self.keyId) }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.API.Organization.AdminApiKeys.Reply.Delete { try await self.contract.organization.adminApiKeys.delete(keyId: self.keyId) }
        }

        public struct Certificate: Sendable {
            let contract: OpenAI.API
            let certificateId: String
            public func get(include: [String]? = nil) async throws(OpenAI.Failure) -> OpenAI.Certificate {
                try await self.contract.organization.certificates.get(certificateId: self.certificateId, OpenAI.API.Organization.Certificates.Request.GetQuery(include: include))
            }
            public func update(name: String? = nil) async throws(OpenAI.Failure) -> OpenAI.Certificate {
                try await self.contract.organization.certificates.update(certificateId: self.certificateId, OpenAI.API.Organization.Certificates.Request.Update(name: name))
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteCertificateResponse { try await self.contract.organization.certificates.delete(certificateId: self.certificateId) }
        }

        public struct Group: Sendable {
            let contract: OpenAI.API
            let groupId: String
            public var roles: OpenAI.Path.Organization.Group.Roles { .init(contract: contract, groupId: groupId) }
            public var users: OpenAI.Path.Organization.Group.Users { .init(contract: contract, groupId: groupId) }
            public func role(_ roleId: String) -> OpenAI.Path.Organization.Group.Role { .init(contract: contract, groupId: groupId, roleId: roleId) }
            public func user(_ userId: String) -> OpenAI.Path.Organization.Group.User { .init(contract: contract, groupId: groupId, userId: userId) }
            public func get() async throws(OpenAI.Failure) -> OpenAI.GroupResponse { try await self.contract.organization.groups.get(groupId: self.groupId) }
            public func update(name: String) async throws(OpenAI.Failure) -> OpenAI.GroupResourceWithSuccess {
                try await self.contract.organization.groups.update(groupId: self.groupId, OpenAI.API.Organization.Groups.Request.Update(name: name))
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.GroupDeletedResource { try await self.contract.organization.groups.delete(groupId: self.groupId) }

            public struct Roles: Sendable {
                let contract: OpenAI.API
                let groupId: String
                public func list(
                    limit: Int64? = nil,
                    after: String? = nil,
                    order: OpenAI.API.Organization.Groups.Roles.Request.ListQuery.Order? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.RoleListResource {
                    try await self.contract.organization.groups.roles.list(groupId: self.groupId, OpenAI.API.Organization.Groups.Roles.Request.ListQuery(limit: limit, after: after, order: order))
                }
                public func create(roleId: String) async throws(OpenAI.Failure) -> OpenAI.GroupRoleAssignment {
                    try await self.contract.organization.groups.roles.create(groupId: self.groupId, OpenAI.API.Organization.Groups.Roles.Request.Create(roleId: roleId))
                }
            }

            public struct Users: Sendable {
                let contract: OpenAI.API
                let groupId: String
                public func list(
                    limit: Int64? = nil,
                    after: String? = nil,
                    order: OpenAI.API.Organization.Groups.Users.Request.ListQuery.Order? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.UserListResource {
                    try await self.contract.organization.groups.users.list(groupId: self.groupId, OpenAI.API.Organization.Groups.Users.Request.ListQuery(limit: limit, after: after, order: order))
                }
                public func create(userId: String) async throws(OpenAI.Failure) -> OpenAI.GroupUserAssignment {
                    try await self.contract.organization.groups.users.create(groupId: self.groupId, OpenAI.API.Organization.Groups.Users.Request.Create(userId: userId))
                }
            }

            public struct Role: Sendable {
                let contract: OpenAI.API
                let groupId: String
                let roleId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.AssignedRoleDetails { try await self.contract.organization.groups.roles.get(groupId: self.groupId, roleId: self.roleId) }
                public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedRoleAssignmentResource {
                    try await self.contract.organization.groups.roles.delete(groupId: self.groupId, roleId: self.roleId)
                }
            }

            public struct User: Sendable {
                let contract: OpenAI.API
                let groupId: String
                let userId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.GroupMemberUser { try await self.contract.organization.groups.users.get(groupId: self.groupId, userId: self.userId) }
                public func delete() async throws(OpenAI.Failure) -> OpenAI.GroupUserDeletedResource {
                    try await self.contract.organization.groups.users.delete(groupId: self.groupId, userId: self.userId)
                }
            }
        }

        public struct Invite: Sendable {
            let contract: OpenAI.API
            let inviteId: String
            public func get() async throws(OpenAI.Failure) -> OpenAI.Invite { try await self.contract.organization.invites.get(inviteId: self.inviteId) }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.InviteDeleteResponse { try await self.contract.organization.invites.delete(inviteId: self.inviteId) }
        }

        public struct Project: Sendable {
            let contract: OpenAI.API
            let projectId: String
            public var apiKeys: OpenAI.Path.Organization.Project.ApiKeys { .init(contract: contract, projectId: projectId) }
            public var certificates: OpenAI.Path.Organization.Project.Certificates { .init(contract: contract, projectId: projectId) }
            public var dataRetention: OpenAI.Path.Organization.Project.DataRetention { .init(contract: contract, projectId: projectId) }
            public var groups: OpenAI.Path.Organization.Project.Groups { .init(contract: contract, projectId: projectId) }
            public var hostedToolPermissions: OpenAI.Path.Organization.Project.HostedToolPermissions { .init(contract: contract, projectId: projectId) }
            public var modelPermissions: OpenAI.Path.Organization.Project.ModelPermissions { .init(contract: contract, projectId: projectId) }
            public var rateLimits: OpenAI.Path.Organization.Project.RateLimits { .init(contract: contract, projectId: projectId) }
            public var serviceAccounts: OpenAI.Path.Organization.Project.ServiceAccounts { .init(contract: contract, projectId: projectId) }
            public var spendAlerts: OpenAI.Path.Organization.Project.SpendAlerts { .init(contract: contract, projectId: projectId) }
            public var users: OpenAI.Path.Organization.Project.Users { .init(contract: contract, projectId: projectId) }
            public var textWatermarking: OpenAI.Path.Organization.Project.TextWatermarking { .init(contract: contract, projectId: projectId) }
            public var spendLimit: OpenAI.Path.Organization.Project.SpendLimit { .init(contract: contract, projectId: projectId) }
            public var apiKeyExpiryPolicy: OpenAI.Path.Organization.Project.ApiKeyExpiryPolicy { .init(contract: contract, projectId: projectId) }
            public var serviceTierSettings: OpenAI.Path.Organization.Project.ServiceTierSettings { .init(contract: contract, projectId: projectId) }
            public var health: OpenAI.Path.Organization.Project.Health { .init(contract: contract, projectId: projectId) }
            public func apiKey(_ apiKeyId: String) -> OpenAI.Path.Organization.Project.ApiKey { .init(contract: contract, projectId: projectId, apiKeyId: apiKeyId) }
            public func group(_ groupId: String) -> OpenAI.Path.Organization.Project.Group { .init(contract: contract, projectId: projectId, groupId: groupId) }
            public func rateLimit(_ rateLimitId: String) -> OpenAI.Path.Organization.Project.RateLimit { .init(contract: contract, projectId: projectId, rateLimitId: rateLimitId) }
            public func serviceAccount(_ serviceAccountId: String) -> OpenAI.Path.Organization.Project.ServiceAccount {
                .init(contract: contract, projectId: projectId, serviceAccountId: serviceAccountId)
            }
            public func alert(_ alertId: String) -> OpenAI.Path.Organization.Project.Alert { .init(contract: contract, projectId: projectId, alertId: alertId) }
            public func user(_ userId: String) -> OpenAI.Path.Organization.Project.User { .init(contract: contract, projectId: projectId, userId: userId) }
            public func get() async throws(OpenAI.Failure) -> OpenAI.Project { try await self.contract.organization.projects.get(projectId: self.projectId) }
            public func update(
                accessPrograms: OpenAI.UpdateProjectAccessProgramsParam? = nil,
                name: String? = nil,
                externalKeyId: String? = nil,
                geography: String? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.Project {
                try await self.contract.organization.projects.update(
                    projectId: self.projectId,
                    OpenAI.API.Organization.Projects.Request.Update(accessPrograms: accessPrograms, name: name, externalKeyId: externalKeyId, geography: geography)
                )
            }
            public func archive() async throws(OpenAI.Failure) -> OpenAI.Project { try await self.contract.organization.projects.archive(projectId: self.projectId) }

            public struct ApiKeys: Sendable {
                let contract: OpenAI.API
                let projectId: String
                public func list(
                    limit: Int64? = nil,
                    after: String? = nil,
                    ownerProjectAccess: OpenAI.API.Organization.Projects.ApiKeys.Request.ListQuery.OwnerProjectAccess? = nil,
                    status: OpenAI.API.Organization.Projects.ApiKeys.Request.ListQuery.Status? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ProjectApiKeyListResponse {
                    try await self.contract.organization.projects.apiKeys.list(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.ApiKeys.Request.ListQuery(limit: limit, after: after, ownerProjectAccess: ownerProjectAccess, status: status)
                    )
                }
            }

            public struct Certificates: Sendable {
                let contract: OpenAI.API
                let projectId: String
                public var activate: OpenAI.Path.Organization.Project.Certificates.Activate { .init(contract: contract, projectId: projectId) }
                public var deactivate: OpenAI.Path.Organization.Project.Certificates.Deactivate { .init(contract: contract, projectId: projectId) }
                public func list(
                    limit: Int64? = nil,
                    after: String? = nil,
                    order: OpenAI.API.Organization.Projects.Certificates.Request.ListQuery.Order? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ListProjectCertificatesResponse {
                    try await self.contract.organization.projects.certificates.list(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.Certificates.Request.ListQuery(limit: limit, after: after, order: order)
                    )
                }

                public struct Activate: Sendable {
                    let contract: OpenAI.API
                    let projectId: String
                    public func create(certificateIds: [String]) async throws(OpenAI.Failure) -> OpenAI.OrganizationProjectCertificateActivationResponse {
                        try await self.contract.organization.projects.certificates.activate.create(
                            projectId: self.projectId,
                            OpenAI.API.Organization.Projects.Certificates.Activate.Request.Create(certificateIds: certificateIds)
                        )
                    }
                }

                public struct Deactivate: Sendable {
                    let contract: OpenAI.API
                    let projectId: String
                    public func create(certificateIds: [String]) async throws(OpenAI.Failure) -> OpenAI.OrganizationProjectCertificateDeactivationResponse {
                        try await self.contract.organization.projects.certificates.deactivate.create(
                            projectId: self.projectId,
                            OpenAI.API.Organization.Projects.Certificates.Deactivate.Request.Create(certificateIds: certificateIds)
                        )
                    }
                }
            }

            public struct DataRetention: Sendable {
                let contract: OpenAI.API
                let projectId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectDataRetention { try await self.contract.organization.projects.dataRetention.get(projectId: self.projectId) }
                public func update(retentionType: OpenAI.API.Organization.Projects.DataRetention.Request.Update.RetentionType) async throws(OpenAI.Failure) -> OpenAI.ProjectDataRetention {
                    try await self.contract.organization.projects.dataRetention.update(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.DataRetention.Request.Update(retentionType: retentionType)
                    )
                }
            }

            public struct Groups: Sendable {
                let contract: OpenAI.API
                let projectId: String
                public func list(
                    limit: Int64? = nil,
                    after: String? = nil,
                    order: OpenAI.API.Organization.Projects.Groups.Request.ListQuery.Order? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ProjectGroupListResource {
                    try await self.contract.organization.projects.groups.list(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.Groups.Request.ListQuery(limit: limit, after: after, order: order)
                    )
                }
                public func create(groupId: String, role: String) async throws(OpenAI.Failure) -> OpenAI.ProjectGroup {
                    try await self.contract.organization.projects.groups.create(projectId: self.projectId, OpenAI.API.Organization.Projects.Groups.Request.Create(groupId: groupId, role: role))
                }
            }

            public struct HostedToolPermissions: Sendable {
                let contract: OpenAI.API
                let projectId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectHostedToolPermissions {
                    try await self.contract.organization.projects.hostedToolPermissions.get(projectId: self.projectId)
                }
                public func update(
                    fileSearch: OpenAI.HostedToolPermissionUpdate? = nil,
                    webSearch: OpenAI.HostedToolPermissionUpdate? = nil,
                    imageGeneration: OpenAI.HostedToolPermissionUpdate? = nil,
                    mcp: OpenAI.HostedToolPermissionUpdate? = nil,
                    codeInterpreter: OpenAI.HostedToolPermissionUpdate? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ProjectHostedToolPermissions {
                    try await self.contract.organization.projects.hostedToolPermissions.update(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.HostedToolPermissions.Request.Update(
                            fileSearch: fileSearch,
                            webSearch: webSearch,
                            imageGeneration: imageGeneration,
                            mcp: mcp,
                            codeInterpreter: codeInterpreter
                        )
                    )
                }
            }

            public struct ModelPermissions: Sendable {
                let contract: OpenAI.API
                let projectId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectModelPermissions { try await self.contract.organization.projects.modelPermissions.get(projectId: self.projectId) }
                public func update(mode: OpenAI.API.Organization.Projects.ModelPermissions.Request.Update.Mode, modelIds: [String]) async throws(OpenAI.Failure) -> OpenAI.ProjectModelPermissions {
                    try await self.contract.organization.projects.modelPermissions.update(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.ModelPermissions.Request.Update(mode: mode, modelIds: modelIds)
                    )
                }
                public func delete() async throws(OpenAI.Failure) -> OpenAI.ProjectModelPermissionsDeleteResponse {
                    try await self.contract.organization.projects.modelPermissions.delete(projectId: self.projectId)
                }
            }

            public struct RateLimits: Sendable {
                let contract: OpenAI.API
                let projectId: String
                public func list(limit: Int64? = nil, after: String? = nil, before: String? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectRateLimitListResponse {
                    try await self.contract.organization.projects.rateLimits.list(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.RateLimits.Request.ListQuery(limit: limit, after: after, before: before)
                    )
                }
            }

            public struct ServiceAccounts: Sendable {
                let contract: OpenAI.API
                let projectId: String
                public func list(limit: Int64? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectServiceAccountListResponse {
                    try await self.contract.organization.projects.serviceAccounts.list(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.ServiceAccounts.Request.ListQuery(limit: limit, after: after)
                    )
                }
                public func create(
                    name: String,
                    spendLimit: OpenAI.CreateSpendLimitParams? = nil,
                    createServiceAccountOnly: Bool? = nil,
                    expiresInSeconds: Int64? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ProjectServiceAccountCreateResponse {
                    try await self.contract.organization.projects.serviceAccounts.create(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.ServiceAccounts.Request.Create(
                            name: name,
                            spendLimit: spendLimit,
                            createServiceAccountOnly: createServiceAccountOnly,
                            expiresInSeconds: expiresInSeconds
                        )
                    )
                }
            }

            public struct SpendAlerts: Sendable {
                let contract: OpenAI.API
                let projectId: String
                public func list(
                    limit: Int64? = nil,
                    order: OpenAI.API.Organization.Projects.SpendAlerts.Request.ListQuery.Order? = nil,
                    after: String? = nil,
                    before: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendAlertListResource {
                    try await self.contract.organization.projects.spendAlerts.list(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.SpendAlerts.Request.ListQuery(limit: limit, order: order, after: after, before: before)
                    )
                }
                public func create(
                    thresholdAmount: Int64,
                    currency: String,
                    interval: String,
                    notificationChannel: OpenAI.SpendAlertNotificationChannel
                ) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendAlert {
                    try await self.contract.organization.projects.spendAlerts.create(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.SpendAlerts.Request.Create(thresholdAmount: thresholdAmount, currency: currency, interval: interval, notificationChannel: notificationChannel)
                    )
                }
            }

            public struct Users: Sendable {
                let contract: OpenAI.API
                let projectId: String
                public func get(limit: Int64? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectUserListResponse {
                    try await self.contract.organization.projects.users.get(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.Users.Request.GetProjectIdQueryQuery(limit: limit, after: after)
                    )
                }
                public func create(role: String, userId: String? = nil, email: String? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectUser {
                    try await self.contract.organization.projects.users.create(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.Users.Request.Create(role: role, userId: userId, email: email)
                    )
                }
            }

            public struct TextWatermarking: Sendable {
                let contract: OpenAI.API
                let projectId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectTextWatermarkingResource {
                    try await self.contract.organization.projects.textWatermarking.get(projectId: self.projectId)
                }
                public func update(
                    enabledModelIds: [String]? = nil,
                    source: OpenAI.API.Organization.Projects.TextWatermarking.Request.Update.Source? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ProjectTextWatermarkingResource {
                    try await self.contract.organization.projects.textWatermarking.update(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.TextWatermarking.Request.Update(enabledModelIds: enabledModelIds, source: source)
                    )
                }
            }

            public struct SpendLimit: Sendable {
                let contract: OpenAI.API
                let projectId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectSpendLimitResource { try await self.contract.organization.projects.spendLimit.get(projectId: self.projectId) }
                public func update(
                    thresholdAmount: Int64,
                    currency: String,
                    interval: String,
                    notificationChannel: OpenAI.SpendLimitEmailNotificationChannelParams? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendLimitResource {
                    try await self.contract.organization.projects.spendLimit.update(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.SpendLimit.Request.Update(thresholdAmount: thresholdAmount, currency: currency, interval: interval, notificationChannel: notificationChannel)
                    )
                }
                public func delete() async throws(OpenAI.Failure) -> OpenAI.ProjectSpendLimitDeletedResource {
                    try await self.contract.organization.projects.spendLimit.delete(projectId: self.projectId)
                }
            }

            public struct ApiKeyExpiryPolicy: Sendable {
                let contract: OpenAI.API
                let projectId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectApiKeyExpiryPolicyResource {
                    try await self.contract.organization.projects.apiKeyExpiryPolicy.get(projectId: self.projectId)
                }
            }

            public struct ServiceTierSettings: Sendable {
                let contract: OpenAI.API
                let projectId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectServiceTierSettingsResource {
                    try await self.contract.organization.projects.serviceTierSettings.get(projectId: self.projectId)
                }
                public func update(
                    default: OpenAI.API.Organization.Projects.ServiceTierSettings.Request.Update.Default? = nil,
                    enabledTiers: OpenAI.API.Organization.Projects.ServiceTierSettings.Request.Update.EnabledTiers? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ProjectServiceTierSettingsResource {
                    try await self.contract.organization.projects.serviceTierSettings.update(
                        projectId: self.projectId,
                        OpenAI.API.Organization.Projects.ServiceTierSettings.Request.Update(default: `default`, enabledTiers: enabledTiers)
                    )
                }
            }

            public struct Health: Sendable {
                let contract: OpenAI.API
                let projectId: String
                public var alerts: OpenAI.Path.Organization.Project.Health.Alerts { .init(contract: contract, projectId: projectId) }
                public var alertRules: OpenAI.Path.Organization.Project.Health.AlertRules { .init(contract: contract, projectId: projectId) }
                public func alert(_ alertId: String) -> OpenAI.Path.Organization.Project.Health.Alert { .init(contract: contract, projectId: projectId, alertId: alertId) }
                public func alertRule(_ alertRuleId: String) -> OpenAI.Path.Organization.Project.Health.AlertRule { .init(contract: contract, projectId: projectId, alertRuleId: alertRuleId) }

                public struct Alerts: Sendable {
                    let contract: OpenAI.API
                    let projectId: String
                }

                public struct AlertRules: Sendable {
                    let contract: OpenAI.API
                    let projectId: String
                    public func get(
                        type: OpenAI.API.Organization.Projects.Health.AlertRules.Request.GetProjectIdQueryQuery.TypeValue? = nil,
                        enabled: Bool? = nil,
                        limit: Int64? = nil,
                        page: String? = nil
                    ) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRulePageResource {
                        try await self.contract.organization.projects.health.alertRules.get(
                            projectId: self.projectId,
                            OpenAI.API.Organization.Projects.Health.AlertRules.Request.GetProjectIdQueryQuery(type: type, enabled: enabled, limit: limit, page: page)
                        )
                    }
                    public func create(
                        name: String,
                        condition: OpenAI.API.Organization.Projects.Health.AlertRules.Request.Create.Condition,
                        enabled: Bool? = nil,
                        filters: OpenAI.AlertRuleFiltersParams? = nil,
                        notifications: OpenAI.AlertRuleNotificationsParams? = nil
                    ) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRuleResource {
                        try await self.contract.organization.projects.health.alertRules.create(
                            projectId: self.projectId,
                            OpenAI.API.Organization.Projects.Health.AlertRules.Request.Create(name: name, condition: condition, enabled: enabled, filters: filters, notifications: notifications)
                        )
                    }
                }

                public struct Alert: Sendable {
                    let contract: OpenAI.API
                    let projectId: String
                    let alertId: String
                    public func get() async throws(OpenAI.Failure) -> OpenAI.HealthAlertResource {
                        try await self.contract.organization.projects.health.alerts.get(projectId: self.projectId, alertId: self.alertId)
                    }
                }

                public struct AlertRule: Sendable {
                    let contract: OpenAI.API
                    let projectId: String
                    let alertRuleId: String
                    public func get() async throws(OpenAI.Failure) -> OpenAI.HealthAlertRuleResource {
                        try await self.contract.organization.projects.health.alertRules.get(projectId: self.projectId, alertRuleId: self.alertRuleId)
                    }
                    public func update(
                        expectedVersion: Int64,
                        name: String? = nil,
                        enabled: Bool? = nil,
                        condition: OpenAI.API.Organization.Projects.Health.AlertRules.Request.Update.Condition? = nil,
                        filters: OpenAI.AlertRuleFiltersParams? = nil,
                        notifications: OpenAI.UpdateAlertRuleNotificationsParams? = nil
                    ) async throws(OpenAI.Failure) -> OpenAI.HealthAlertRuleResource {
                        try await self.contract.organization.projects.health.alertRules.update(
                            projectId: self.projectId,
                            alertRuleId: self.alertRuleId,
                            OpenAI.API.Organization.Projects.Health.AlertRules.Request.Update(
                                expectedVersion: expectedVersion,
                                name: name,
                                enabled: enabled,
                                condition: condition,
                                filters: filters,
                                notifications: notifications
                            )
                        )
                    }
                    public func delete(expectedVersion: Int64) async throws(OpenAI.Failure) -> OpenAI.DeletedHealthAlertRuleResource {
                        try await self.contract.organization.projects.health.alertRules.delete(
                            projectId: self.projectId,
                            alertRuleId: self.alertRuleId,
                            OpenAI.API.Organization.Projects.Health.AlertRules.Request.DeleteQuery(expectedVersion: expectedVersion)
                        )
                    }
                }
            }

            public struct ApiKey: Sendable {
                let contract: OpenAI.API
                let projectId: String
                let apiKeyId: String
                public func get(includeDisabled: Bool? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectApiKey {
                    try await self.contract.organization.projects.apiKeys.get(
                        projectId: self.projectId,
                        apiKeyId: self.apiKeyId,
                        OpenAI.API.Organization.Projects.ApiKeys.Request.GetQuery(includeDisabled: includeDisabled)
                    )
                }
                public func update(
                    spendLimit: OpenAI.UpdateProjectKeySpendLimitParams? = nil,
                    expiresInSeconds: Int64? = nil,
                    scopes: [String]? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ProjectApiKey {
                    try await self.contract.organization.projects.apiKeys.update(
                        projectId: self.projectId,
                        apiKeyId: self.apiKeyId,
                        OpenAI.API.Organization.Projects.ApiKeys.Request.Update(spendLimit: spendLimit, expiresInSeconds: expiresInSeconds, scopes: scopes)
                    )
                }
                public func delete() async throws(OpenAI.Failure) -> OpenAI.ProjectApiKeyDeleteResponse {
                    try await self.contract.organization.projects.apiKeys.delete(projectId: self.projectId, apiKeyId: self.apiKeyId)
                }
            }

            public struct Group: Sendable {
                let contract: OpenAI.API
                let projectId: String
                let groupId: String
                public func get(groupType: OpenAI.API.Organization.Projects.Groups.Request.GetQuery.GroupType? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectGroup {
                    try await self.contract.organization.projects.groups.get(
                        projectId: self.projectId,
                        groupId: self.groupId,
                        OpenAI.API.Organization.Projects.Groups.Request.GetQuery(groupType: groupType)
                    )
                }
                public func delete() async throws(OpenAI.Failure) -> OpenAI.ProjectGroupDeletedResource {
                    try await self.contract.organization.projects.groups.delete(projectId: self.projectId, groupId: self.groupId)
                }
            }

            public struct RateLimit: Sendable {
                let contract: OpenAI.API
                let projectId: String
                let rateLimitId: String
                public func update(
                    maxRequestsPer1Minute: Int64? = nil,
                    maxTokensPer1Minute: Int64? = nil,
                    maxImagesPer1Minute: Int64? = nil,
                    maxAudioMegabytesPer1Minute: Int64? = nil,
                    maxRequestsPer1Day: Int64? = nil,
                    batch1DayMaxInputTokens: Int64? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ProjectRateLimit {
                    try await self.contract.organization.projects.rateLimits.update(
                        projectId: self.projectId,
                        rateLimitId: self.rateLimitId,
                        OpenAI.API.Organization.Projects.RateLimits.Request.Update(
                            maxRequestsPer1Minute: maxRequestsPer1Minute,
                            maxTokensPer1Minute: maxTokensPer1Minute,
                            maxImagesPer1Minute: maxImagesPer1Minute,
                            maxAudioMegabytesPer1Minute: maxAudioMegabytesPer1Minute,
                            maxRequestsPer1Day: maxRequestsPer1Day,
                            batch1DayMaxInputTokens: batch1DayMaxInputTokens
                        )
                    )
                }
            }

            public struct ServiceAccount: Sendable {
                let contract: OpenAI.API
                let projectId: String
                let serviceAccountId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectServiceAccount {
                    try await self.contract.organization.projects.serviceAccounts.get(projectId: self.projectId, serviceAccountId: self.serviceAccountId)
                }
                public func update(name: String? = nil, role: OpenAI.API.Organization.Projects.ServiceAccounts.Request.Update.Role? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectServiceAccount
                {
                    try await self.contract.organization.projects.serviceAccounts.update(
                        projectId: self.projectId,
                        serviceAccountId: self.serviceAccountId,
                        OpenAI.API.Organization.Projects.ServiceAccounts.Request.Update(name: name, role: role)
                    )
                }
                public func delete() async throws(OpenAI.Failure) -> OpenAI.ProjectServiceAccountDeleteResponse {
                    try await self.contract.organization.projects.serviceAccounts.delete(projectId: self.projectId, serviceAccountId: self.serviceAccountId)
                }
                public func apiKeys(
                    name: String? = nil,
                    scopes: [String]? = nil,
                    expiresInSeconds: Int64? = nil,
                    spendLimit: OpenAI.CreateSpendLimitParams? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ServiceAccountApiKeyBody {
                    try await self.contract.organization.projects.serviceAccounts.apiKeys(
                        projectId: self.projectId,
                        serviceAccountId: self.serviceAccountId,
                        OpenAI.API.Organization.Projects.ServiceAccounts.Request.ApiKeys(name: name, scopes: scopes, expiresInSeconds: expiresInSeconds, spendLimit: spendLimit)
                    )
                }
            }

            public struct Alert: Sendable {
                let contract: OpenAI.API
                let projectId: String
                let alertId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectSpendAlert {
                    try await self.contract.organization.projects.spendAlerts.get(projectId: self.projectId, alertId: self.alertId)
                }
                public func update(
                    thresholdAmount: Int64,
                    currency: String,
                    interval: String,
                    notificationChannel: OpenAI.SpendAlertNotificationChannel
                ) async throws(OpenAI.Failure) -> OpenAI.ProjectSpendAlert {
                    try await self.contract.organization.projects.spendAlerts.update(
                        projectId: self.projectId,
                        alertId: self.alertId,
                        OpenAI.API.Organization.Projects.SpendAlerts.Request.Update(thresholdAmount: thresholdAmount, currency: currency, interval: interval, notificationChannel: notificationChannel)
                    )
                }
                public func delete() async throws(OpenAI.Failure) -> OpenAI.ProjectSpendAlertDeletedResource {
                    try await self.contract.organization.projects.spendAlerts.delete(projectId: self.projectId, alertId: self.alertId)
                }
            }

            public struct User: Sendable {
                let contract: OpenAI.API
                let projectId: String
                let userId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.ProjectUser { try await self.contract.organization.projects.users.get(projectId: self.projectId, userId: self.userId) }
                public func update(role: String? = nil) async throws(OpenAI.Failure) -> OpenAI.ProjectUser {
                    try await self.contract.organization.projects.users.update(projectId: self.projectId, userId: self.userId, OpenAI.API.Organization.Projects.Users.Request.Update(role: role))
                }
                public func delete() async throws(OpenAI.Failure) -> OpenAI.ProjectUserDeleteResponse {
                    try await self.contract.organization.projects.users.delete(projectId: self.projectId, userId: self.userId)
                }
            }
        }

        public struct Role: Sendable {
            let contract: OpenAI.API
            let roleId: String
            public func get() async throws(OpenAI.Failure) -> OpenAI.Role { try await self.contract.organization.roles.get(roleId: self.roleId) }
            public func update(permissions: [String]? = nil, description: String? = nil, roleName: String? = nil) async throws(OpenAI.Failure) -> OpenAI.Role {
                try await self.contract.organization.roles.update(
                    roleId: self.roleId,
                    OpenAI.API.Organization.Roles.Request.Update(permissions: permissions, description: description, roleName: roleName)
                )
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.RoleDeletedResource { try await self.contract.organization.roles.delete(roleId: self.roleId) }
        }

        public struct Alert: Sendable {
            let contract: OpenAI.API
            let alertId: String
            public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendAlert { try await self.contract.organization.spendAlerts.get(alertId: self.alertId) }
            public func update(
                thresholdAmount: Int64,
                currency: String,
                interval: String,
                notificationChannel: OpenAI.SpendAlertNotificationChannel
            ) async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendAlert {
                try await self.contract.organization.spendAlerts.update(
                    alertId: self.alertId,
                    OpenAI.API.Organization.SpendAlerts.Request.Update(thresholdAmount: thresholdAmount, currency: currency, interval: interval, notificationChannel: notificationChannel)
                )
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.OrganizationSpendAlertDeletedResource { try await self.contract.organization.spendAlerts.delete(alertId: self.alertId) }
        }

        public struct User: Sendable {
            let contract: OpenAI.API
            let userId: String
            public var roles: OpenAI.Path.Organization.User.Roles { .init(contract: contract, userId: userId) }
            public func role(_ roleId: String) -> OpenAI.Path.Organization.User.Role { .init(contract: contract, userId: userId, roleId: roleId) }
            public func get() async throws(OpenAI.Failure) -> OpenAI.User { try await self.contract.organization.users.get(userId: self.userId) }
            public func update(role: String? = nil, roleId: String? = nil, technicalLevel: String? = nil, developerPersona: String? = nil) async throws(OpenAI.Failure) -> OpenAI.User {
                try await self.contract.organization.users.update(
                    userId: self.userId,
                    OpenAI.API.Organization.Users.Request.Update(role: role, roleId: roleId, technicalLevel: technicalLevel, developerPersona: developerPersona)
                )
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.UserDeleteResponse { try await self.contract.organization.users.delete(userId: self.userId) }

            public struct Roles: Sendable {
                let contract: OpenAI.API
                let userId: String
                public func list(
                    limit: Int64? = nil,
                    after: String? = nil,
                    order: OpenAI.API.Organization.Users.Roles.Request.ListQuery.Order? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.RoleListResource {
                    try await self.contract.organization.users.roles.list(userId: self.userId, OpenAI.API.Organization.Users.Roles.Request.ListQuery(limit: limit, after: after, order: order))
                }
                public func create(roleId: String) async throws(OpenAI.Failure) -> OpenAI.UserRoleAssignment {
                    try await self.contract.organization.users.roles.create(userId: self.userId, OpenAI.API.Organization.Users.Roles.Request.Create(roleId: roleId))
                }
            }

            public struct Role: Sendable {
                let contract: OpenAI.API
                let userId: String
                let roleId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.AssignedRoleDetails { try await self.contract.organization.users.roles.get(userId: self.userId, roleId: self.roleId) }
                public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedRoleAssignmentResource {
                    try await self.contract.organization.users.roles.delete(userId: self.userId, roleId: self.roleId)
                }
            }
        }

        public struct ExternalKey: Sendable {
            let contract: OpenAI.API
            let externalKeyId: String
            public func get() async throws(OpenAI.Failure) -> OpenAI.ExternalKeyResource { try await self.contract.organization.externalKeys.get(externalKeyId: self.externalKeyId) }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.ExternalKeyResource { try await self.contract.organization.externalKeys.delete(externalKeyId: self.externalKeyId) }
            public func validate() async throws(OpenAI.Failure) -> OpenAI.ValidateExternalKeyResource { try await self.contract.organization.externalKeys.validate(externalKeyId: self.externalKeyId) }
        }

        public struct WorkloadIdentityProvider: Sendable {
            let contract: OpenAI.API
            let workloadIdentityProviderId: String
            public var federationRules: OpenAI.Path.Organization.WorkloadIdentityProvider.FederationRules { .init(contract: contract, workloadIdentityProviderId: workloadIdentityProviderId) }
            public func workloadIdentityFederationRule(_ workloadIdentityFederationRuleId: String) -> OpenAI.Path.Organization.WorkloadIdentityProvider.WorkloadIdentityFederationRule {
                .init(contract: contract, workloadIdentityProviderId: workloadIdentityProviderId, workloadIdentityFederationRuleId: workloadIdentityFederationRuleId)
            }
            public func get() async throws(OpenAI.Failure) -> OpenAI.PlatformProvider {
                try await self.contract.organization.workloadIdentityProviders.get(workloadIdentityProviderId: self.workloadIdentityProviderId)
            }
            public func update(
                name: String? = nil,
                issuer: String? = nil,
                audience: String? = nil,
                verification: OpenAI.API.Organization.WorkloadIdentityProviders.Request.Update.Verification? = nil,
                description: String? = nil,
                attributeTransformations: [OpenAI.TransformationParam]? = nil,
                enabled: Bool? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.PlatformProvider {
                try await self.contract.organization.workloadIdentityProviders.update(
                    workloadIdentityProviderId: self.workloadIdentityProviderId,
                    OpenAI.API.Organization.WorkloadIdentityProviders.Request.Update(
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

            public struct FederationRules: Sendable {
                let contract: OpenAI.API
                let workloadIdentityProviderId: String
                public func list(
                    limit: Int64? = nil,
                    order: String? = nil,
                    after: String? = nil,
                    serviceAccountId: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.PlatformFederationRuleListResource {
                    try await self.contract.organization.workloadIdentityProviders.federationRules.list(
                        workloadIdentityProviderId: self.workloadIdentityProviderId,
                        OpenAI.API.Organization.WorkloadIdentityProviders.FederationRules.Request.ListQuery(limit: limit, order: order, after: after, serviceAccountId: serviceAccountId)
                    )
                }
                public func create(
                    projectId: String,
                    serviceAccountId: String,
                    attributeMatchers: [String: OpenAI.API.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.AttributeMatchers],
                    name: String? = nil,
                    description: String? = nil,
                    permissions: OpenAI.API.Organization.WorkloadIdentityProviders.FederationRules.Request.Create.Permissions? = nil,
                    enabled: Bool? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.PlatformFederationRule {
                    try await self.contract.organization.workloadIdentityProviders.federationRules.create(
                        workloadIdentityProviderId: self.workloadIdentityProviderId,
                        OpenAI.API.Organization.WorkloadIdentityProviders.FederationRules.Request.Create(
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

            public struct WorkloadIdentityFederationRule: Sendable {
                let contract: OpenAI.API
                let workloadIdentityProviderId: String
                let workloadIdentityFederationRuleId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.PlatformFederationRule {
                    try await self.contract.organization.workloadIdentityProviders.federationRules.get(
                        workloadIdentityProviderId: self.workloadIdentityProviderId,
                        workloadIdentityFederationRuleId: self.workloadIdentityFederationRuleId
                    )
                }
                public func update(
                    name: String? = nil,
                    description: String? = nil,
                    attributeMatchers: [String: OpenAI.API.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.AttributeMatchers]? = nil,
                    permissions: OpenAI.API.Organization.WorkloadIdentityProviders.FederationRules.Request.Update.Permissions? = nil,
                    enabled: Bool? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.PlatformFederationRule {
                    try await self.contract.organization.workloadIdentityProviders.federationRules.update(
                        workloadIdentityProviderId: self.workloadIdentityProviderId,
                        workloadIdentityFederationRuleId: self.workloadIdentityFederationRuleId,
                        OpenAI.API.Organization.WorkloadIdentityProviders.FederationRules.Request.Update(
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
        }

        public struct ExternalStorageStep: Sendable {
            let contract: OpenAI.API
            let externalStorageId: String
            public func get() async throws(OpenAI.Failure) -> OpenAI.ExternalStorageResponse { try await self.contract.organization.externalStorage.get(externalStorageId: self.externalStorageId) }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.ExternalStorageDeletedResource {
                try await self.contract.organization.externalStorage.delete(externalStorageId: self.externalStorageId)
            }
            public func validate() async throws(OpenAI.Failure) -> OpenAI.ExternalStorageResponse {
                try await self.contract.organization.externalStorage.validate(externalStorageId: self.externalStorageId)
            }
        }

        public struct WebhookEndpoint: Sendable {
            let contract: OpenAI.API
            let webhookEndpointId: String
            public func get() async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointBody {
                try await self.contract.organization.webhookEndpoints.get(webhookEndpointId: self.webhookEndpointId)
            }
            public func update(name: String? = nil, url: String? = nil, eventTypes: [String]? = nil) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointBody {
                try await self.contract.organization.webhookEndpoints.update(
                    webhookEndpointId: self.webhookEndpointId,
                    OpenAI.API.Organization.WebhookEndpoints.Request.Update(name: name, url: url, eventTypes: eventTypes)
                )
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.OrganizationDeletedWebhookEndpointResource {
                try await self.contract.organization.webhookEndpoints.delete(webhookEndpointId: self.webhookEndpointId)
            }
            public func rotateSecret(keepOldSecretActiveFor24Hours: Bool? = nil) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointWithSecretResource {
                try await self.contract.organization.webhookEndpoints.rotateSecret(
                    webhookEndpointId: self.webhookEndpointId,
                    OpenAI.API.Organization.WebhookEndpoints.Request.RotateSecret(keepOldSecretActiveFor24Hours: keepOldSecretActiveFor24Hours)
                )
            }
            public func test(eventType: String) async throws(OpenAI.Failure) -> OpenAI.OrganizationWebhookEndpointTestResultResource {
                try await self.contract.organization.webhookEndpoints.test(webhookEndpointId: self.webhookEndpointId, OpenAI.API.Organization.WebhookEndpoints.Request.Test(eventType: eventType))
            }
        }
    }
}
