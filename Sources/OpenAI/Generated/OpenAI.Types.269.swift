import Coder_Macros
public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLog: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: OpenAI.AuditLog.TypeValue
        public var effectiveAt: Int64
        public var project: OpenAI.AuditLog.Project?
        public var actor: OpenAI.AuditLogActor?
        @Named("api_key.created")
        public var apiKeyCreated: OpenAI.AuditLog.ApiKeyCreated?
        @Named("api_key.updated")
        public var apiKeyUpdated: OpenAI.AuditLog.ApiKeyUpdated?
        @Named("api_key.deleted")
        public var apiKeyDeleted: OpenAI.AuditLog.ApiKeyDeleted?
        @Named("checkpoint.permission.created")
        public var checkpointPermissionCreated: OpenAI.AuditLog.CheckpointPermissionCreated?
        @Named("checkpoint.permission.deleted")
        public var checkpointPermissionDeleted: OpenAI.AuditLog.CheckpointPermissionDeleted?
        @Named("external_key.registered")
        public var externalKeyRegistered: OpenAI.AuditLog.ExternalKeyRegistered?
        @Named("external_key.removed")
        public var externalKeyRemoved: OpenAI.AuditLog.ExternalKeyRemoved?
        @Named("external_storage.registered")
        public var externalStorageRegistered: OpenAI.AuditLog.ExternalStorageRegistered?
        @Named("external_storage.removed")
        public var externalStorageRemoved: OpenAI.AuditLog.ExternalStorageRemoved?
        @Named("group.created")
        public var groupCreated: OpenAI.AuditLog.GroupCreated?
        @Named("group.updated")
        public var groupUpdated: OpenAI.AuditLog.GroupUpdated?
        @Named("group.deleted")
        public var groupDeleted: OpenAI.AuditLog.GroupDeleted?
        @Named("scim.enabled")
        public var scimEnabled: OpenAI.AuditLog.ScimEnabled?
        @Named("scim.disabled")
        public var scimDisabled: OpenAI.AuditLog.ScimDisabled?
        @Named("invite.sent")
        public var inviteSent: OpenAI.AuditLog.InviteSent?
        @Named("invite.accepted")
        public var inviteAccepted: OpenAI.AuditLog.InviteAccepted?
        @Named("invite.deleted")
        public var inviteDeleted: OpenAI.AuditLog.InviteDeleted?
        @Named("ip_allowlist.created")
        public var ipAllowlistCreated: OpenAI.AuditLog.IpAllowlistCreated?
        @Named("ip_allowlist.updated")
        public var ipAllowlistUpdated: OpenAI.AuditLog.IpAllowlistUpdated?
        @Named("ip_allowlist.deleted")
        public var ipAllowlistDeleted: OpenAI.AuditLog.IpAllowlistDeleted?
        @Named("ip_allowlist.config.activated")
        public var ipAllowlistConfigActivated: OpenAI.AuditLog.IpAllowlistConfigActivated?
        @Named("ip_allowlist.config.deactivated")
        public var ipAllowlistConfigDeactivated: OpenAI.AuditLog.IpAllowlistConfigDeactivated?
        @Named("login.succeeded")
        public var loginSucceeded: JSON?
        @Named("login.failed")
        public var loginFailed: OpenAI.AuditLog.LoginFailed?
        @Named("logout.succeeded")
        public var logoutSucceeded: JSON?
        @Named("logout.failed")
        public var logoutFailed: OpenAI.AuditLog.LogoutFailed?
        @Named("organization.updated")
        public var organizationUpdated: OpenAI.AuditLog.OrganizationUpdated?
        @Named("project.created")
        public var projectCreated: OpenAI.AuditLog.ProjectCreated?
        @Named("project.updated")
        public var projectUpdated: OpenAI.AuditLog.ProjectUpdated?
        @Named("project.archived")
        public var projectArchived: OpenAI.AuditLog.ProjectArchived?
        @Named("project.deleted")
        public var projectDeleted: OpenAI.AuditLog.ProjectDeleted?
        @Named("rate_limit.updated")
        public var rateLimitUpdated: OpenAI.AuditLog.RateLimitUpdated?
        @Named("rate_limit.deleted")
        public var rateLimitDeleted: OpenAI.AuditLog.RateLimitDeleted?
        @Named("role.created")
        public var roleCreated: OpenAI.AuditLog.RoleCreated?
        @Named("role.updated")
        public var roleUpdated: OpenAI.AuditLog.RoleUpdated?
        @Named("role.deleted")
        public var roleDeleted: OpenAI.AuditLog.RoleDeleted?
        @Named("role.assignment.created")
        public var roleAssignmentCreated: OpenAI.AuditLog.RoleAssignmentCreated?
        @Named("role.assignment.deleted")
        public var roleAssignmentDeleted: OpenAI.AuditLog.RoleAssignmentDeleted?
        @Named("role.bound_to_resource")
        public var roleBoundToResource: OpenAI.AuditLog.RoleBoundToResource?
        @Named("role.unbound_from_resource")
        public var roleUnboundFromResource: OpenAI.AuditLog.RoleUnboundFromResource?
        @Named("service_account.created")
        public var serviceAccountCreated: OpenAI.AuditLog.ServiceAccountCreated?
        @Named("service_account.updated")
        public var serviceAccountUpdated: OpenAI.AuditLog.ServiceAccountUpdated?
        @Named("service_account.deleted")
        public var serviceAccountDeleted: OpenAI.AuditLog.ServiceAccountDeleted?
        @Named("workload_identity_provider.created")
        public var workloadIdentityProviderCreated: OpenAI.AuditLog.WorkloadIdentityProviderCreated?
        @Named("workload_identity_provider.updated")
        public var workloadIdentityProviderUpdated: OpenAI.AuditLog.WorkloadIdentityProviderUpdated?
        @Named("workload_identity_provider.deleted")
        public var workloadIdentityProviderDeleted: OpenAI.AuditLog.WorkloadIdentityProviderDeleted?
        @Named("workload_identity_provider_mapping.created")
        public var workloadIdentityProviderMappingCreated: OpenAI.AuditLog.WorkloadIdentityProviderMappingCreated?
        @Named("workload_identity_provider_mapping.updated")
        public var workloadIdentityProviderMappingUpdated: OpenAI.AuditLog.WorkloadIdentityProviderMappingUpdated?
        @Named("workload_identity_provider_mapping.deleted")
        public var workloadIdentityProviderMappingDeleted: OpenAI.AuditLog.WorkloadIdentityProviderMappingDeleted?
        @Named("user.added")
        public var userAdded: OpenAI.AuditLog.UserAdded?
        @Named("user.updated")
        public var userUpdated: OpenAI.AuditLog.UserUpdated?
        @Named("user.deleted")
        public var userDeleted: OpenAI.AuditLog.UserDeleted?
        @Named("certificate.created")
        public var certificateCreated: OpenAI.AuditLog.CertificateCreated?
        @Named("certificate.updated")
        public var certificateUpdated: OpenAI.AuditLog.CertificateUpdated?
        @Named("certificate.deleted")
        public var certificateDeleted: OpenAI.AuditLog.CertificateDeleted?
        @Named("certificates.activated")
        public var certificatesActivated: OpenAI.AuditLog.CertificatesActivated?
        @Named("certificates.deactivated")
        public var certificatesDeactivated: OpenAI.AuditLog.CertificatesDeactivated?

        public init(
            id: String,
            type: OpenAI.AuditLog.TypeValue,
            effectiveAt: Int64,
            project: OpenAI.AuditLog.Project? = nil,
            actor: OpenAI.AuditLogActor? = nil,
            apiKeyCreated: OpenAI.AuditLog.ApiKeyCreated? = nil,
            apiKeyUpdated: OpenAI.AuditLog.ApiKeyUpdated? = nil,
            apiKeyDeleted: OpenAI.AuditLog.ApiKeyDeleted? = nil,
            checkpointPermissionCreated: OpenAI.AuditLog.CheckpointPermissionCreated? = nil,
            checkpointPermissionDeleted: OpenAI.AuditLog.CheckpointPermissionDeleted? = nil,
            externalKeyRegistered: OpenAI.AuditLog.ExternalKeyRegistered? = nil,
            externalKeyRemoved: OpenAI.AuditLog.ExternalKeyRemoved? = nil,
            externalStorageRegistered: OpenAI.AuditLog.ExternalStorageRegistered? = nil,
            externalStorageRemoved: OpenAI.AuditLog.ExternalStorageRemoved? = nil,
            groupCreated: OpenAI.AuditLog.GroupCreated? = nil,
            groupUpdated: OpenAI.AuditLog.GroupUpdated? = nil,
            groupDeleted: OpenAI.AuditLog.GroupDeleted? = nil,
            scimEnabled: OpenAI.AuditLog.ScimEnabled? = nil,
            scimDisabled: OpenAI.AuditLog.ScimDisabled? = nil,
            inviteSent: OpenAI.AuditLog.InviteSent? = nil,
            inviteAccepted: OpenAI.AuditLog.InviteAccepted? = nil,
            inviteDeleted: OpenAI.AuditLog.InviteDeleted? = nil,
            ipAllowlistCreated: OpenAI.AuditLog.IpAllowlistCreated? = nil,
            ipAllowlistUpdated: OpenAI.AuditLog.IpAllowlistUpdated? = nil,
            ipAllowlistDeleted: OpenAI.AuditLog.IpAllowlistDeleted? = nil,
            ipAllowlistConfigActivated: OpenAI.AuditLog.IpAllowlistConfigActivated? = nil,
            ipAllowlistConfigDeactivated: OpenAI.AuditLog.IpAllowlistConfigDeactivated? = nil,
            loginSucceeded: JSON? = nil,
            loginFailed: OpenAI.AuditLog.LoginFailed? = nil,
            logoutSucceeded: JSON? = nil,
            logoutFailed: OpenAI.AuditLog.LogoutFailed? = nil,
            organizationUpdated: OpenAI.AuditLog.OrganizationUpdated? = nil,
            projectCreated: OpenAI.AuditLog.ProjectCreated? = nil,
            projectUpdated: OpenAI.AuditLog.ProjectUpdated? = nil,
            projectArchived: OpenAI.AuditLog.ProjectArchived? = nil,
            projectDeleted: OpenAI.AuditLog.ProjectDeleted? = nil,
            rateLimitUpdated: OpenAI.AuditLog.RateLimitUpdated? = nil,
            rateLimitDeleted: OpenAI.AuditLog.RateLimitDeleted? = nil,
            roleCreated: OpenAI.AuditLog.RoleCreated? = nil,
            roleUpdated: OpenAI.AuditLog.RoleUpdated? = nil,
            roleDeleted: OpenAI.AuditLog.RoleDeleted? = nil,
            roleAssignmentCreated: OpenAI.AuditLog.RoleAssignmentCreated? = nil,
            roleAssignmentDeleted: OpenAI.AuditLog.RoleAssignmentDeleted? = nil,
            roleBoundToResource: OpenAI.AuditLog.RoleBoundToResource? = nil,
            roleUnboundFromResource: OpenAI.AuditLog.RoleUnboundFromResource? = nil,
            serviceAccountCreated: OpenAI.AuditLog.ServiceAccountCreated? = nil,
            serviceAccountUpdated: OpenAI.AuditLog.ServiceAccountUpdated? = nil,
            serviceAccountDeleted: OpenAI.AuditLog.ServiceAccountDeleted? = nil,
            workloadIdentityProviderCreated: OpenAI.AuditLog.WorkloadIdentityProviderCreated? = nil,
            workloadIdentityProviderUpdated: OpenAI.AuditLog.WorkloadIdentityProviderUpdated? = nil,
            workloadIdentityProviderDeleted: OpenAI.AuditLog.WorkloadIdentityProviderDeleted? = nil,
            workloadIdentityProviderMappingCreated: OpenAI.AuditLog.WorkloadIdentityProviderMappingCreated? = nil,
            workloadIdentityProviderMappingUpdated: OpenAI.AuditLog.WorkloadIdentityProviderMappingUpdated? = nil,
            workloadIdentityProviderMappingDeleted: OpenAI.AuditLog.WorkloadIdentityProviderMappingDeleted? = nil,
            userAdded: OpenAI.AuditLog.UserAdded? = nil,
            userUpdated: OpenAI.AuditLog.UserUpdated? = nil,
            userDeleted: OpenAI.AuditLog.UserDeleted? = nil,
            certificateCreated: OpenAI.AuditLog.CertificateCreated? = nil,
            certificateUpdated: OpenAI.AuditLog.CertificateUpdated? = nil,
            certificateDeleted: OpenAI.AuditLog.CertificateDeleted? = nil,
            certificatesActivated: OpenAI.AuditLog.CertificatesActivated? = nil,
            certificatesDeactivated: OpenAI.AuditLog.CertificatesDeactivated? = nil
        ) {
            self.id = id
            self.type = type
            self.effectiveAt = effectiveAt
            self.project = project
            self.actor = actor
            self.apiKeyCreated = apiKeyCreated
            self.apiKeyUpdated = apiKeyUpdated
            self.apiKeyDeleted = apiKeyDeleted
            self.checkpointPermissionCreated = checkpointPermissionCreated
            self.checkpointPermissionDeleted = checkpointPermissionDeleted
            self.externalKeyRegistered = externalKeyRegistered
            self.externalKeyRemoved = externalKeyRemoved
            self.externalStorageRegistered = externalStorageRegistered
            self.externalStorageRemoved = externalStorageRemoved
            self.groupCreated = groupCreated
            self.groupUpdated = groupUpdated
            self.groupDeleted = groupDeleted
            self.scimEnabled = scimEnabled
            self.scimDisabled = scimDisabled
            self.inviteSent = inviteSent
            self.inviteAccepted = inviteAccepted
            self.inviteDeleted = inviteDeleted
            self.ipAllowlistCreated = ipAllowlistCreated
            self.ipAllowlistUpdated = ipAllowlistUpdated
            self.ipAllowlistDeleted = ipAllowlistDeleted
            self.ipAllowlistConfigActivated = ipAllowlistConfigActivated
            self.ipAllowlistConfigDeactivated = ipAllowlistConfigDeactivated
            self.loginSucceeded = loginSucceeded
            self.loginFailed = loginFailed
            self.logoutSucceeded = logoutSucceeded
            self.logoutFailed = logoutFailed
            self.organizationUpdated = organizationUpdated
            self.projectCreated = projectCreated
            self.projectUpdated = projectUpdated
            self.projectArchived = projectArchived
            self.projectDeleted = projectDeleted
            self.rateLimitUpdated = rateLimitUpdated
            self.rateLimitDeleted = rateLimitDeleted
            self.roleCreated = roleCreated
            self.roleUpdated = roleUpdated
            self.roleDeleted = roleDeleted
            self.roleAssignmentCreated = roleAssignmentCreated
            self.roleAssignmentDeleted = roleAssignmentDeleted
            self.roleBoundToResource = roleBoundToResource
            self.roleUnboundFromResource = roleUnboundFromResource
            self.serviceAccountCreated = serviceAccountCreated
            self.serviceAccountUpdated = serviceAccountUpdated
            self.serviceAccountDeleted = serviceAccountDeleted
            self.workloadIdentityProviderCreated = workloadIdentityProviderCreated
            self.workloadIdentityProviderUpdated = workloadIdentityProviderUpdated
            self.workloadIdentityProviderDeleted = workloadIdentityProviderDeleted
            self.workloadIdentityProviderMappingCreated = workloadIdentityProviderMappingCreated
            self.workloadIdentityProviderMappingUpdated = workloadIdentityProviderMappingUpdated
            self.workloadIdentityProviderMappingDeleted = workloadIdentityProviderMappingDeleted
            self.userAdded = userAdded
            self.userUpdated = userUpdated
            self.userDeleted = userDeleted
            self.certificateCreated = certificateCreated
            self.certificateUpdated = certificateUpdated
            self.certificateDeleted = certificateDeleted
            self.certificatesActivated = certificatesActivated
            self.certificatesDeactivated = certificatesDeactivated
        }
    }
}

extension OpenAI.AuditLog.ApiKeyCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var scopes: [String]?

        public init(scopes: [String]? = nil) {
            self.scopes = scopes
        }
    }
}

extension OpenAI.AuditLog.ApiKeyUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangesRequested: Hashable, Sendable, JSON.Coded {
        public var scopes: [String]?
        public var expiresInSeconds: Int64?

        public init(scopes: [String]? = nil, expiresInSeconds: Int64? = nil) {
            self.scopes = scopes
            self.expiresInSeconds = expiresInSeconds
        }
    }
}

extension OpenAI.AuditLog.CheckpointPermissionCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var projectId: String?
        public var fineTunedModelCheckpoint: String?

        public init(projectId: String? = nil, fineTunedModelCheckpoint: String? = nil) {
            self.projectId = projectId
            self.fineTunedModelCheckpoint = fineTunedModelCheckpoint
        }
    }
}

extension OpenAI.AuditLog.ExternalStorageRegistered.Data.Provider {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI.AuditLog.ExternalStorageRegistered.Data {
    public enum Provider: Hashable, Sendable, JSON.Coded {
        indirect case awsExternalStorageProviderResponse(OpenAI.AwsExternalStorageProviderResponse)
        indirect case azureExternalStorageProviderResponse(OpenAI.AzureExternalStorageProviderResponse)
        indirect case gcpExternalStorageProviderResponse(OpenAI.GcpExternalStorageProviderResponse)
        indirect case ociExternalStorageProviderResponse(OpenAI.OciExternalStorageProviderResponse)
        indirect case object(OpenAI.AuditLog.ExternalStorageRegistered.Data.Provider.Object)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("azure") { return .azureExternalStorageProviderResponse(try OpenAI.AzureExternalStorageProviderResponse.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("gcp") { return .gcpExternalStorageProviderResponse(try OpenAI.GcpExternalStorageProviderResponse.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("aws") { return .awsExternalStorageProviderResponse(try OpenAI.AwsExternalStorageProviderResponse.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("oci") { return .ociExternalStorageProviderResponse(try OpenAI.OciExternalStorageProviderResponse.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("custom_endpoint") { return .object(try OpenAI.AuditLog.ExternalStorageRegistered.Data.Provider.Object.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .awsExternalStorageProviderResponse(let value): try OpenAI.AwsExternalStorageProviderResponse.coder.json(value)
                    case .azureExternalStorageProviderResponse(let value): try OpenAI.AzureExternalStorageProviderResponse.coder.json(value)
                    case .gcpExternalStorageProviderResponse(let value): try OpenAI.GcpExternalStorageProviderResponse.coder.json(value)
                    case .ociExternalStorageProviderResponse(let value): try OpenAI.OciExternalStorageProviderResponse.coder.json(value)
                    case .object(let value): try OpenAI.AuditLog.ExternalStorageRegistered.Data.Provider.Object.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.AuditLog.ExternalStorageRegistered {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var provider: OpenAI.AuditLog.ExternalStorageRegistered.Data.Provider?
        public var geography: String?

        public init(provider: OpenAI.AuditLog.ExternalStorageRegistered.Data.Provider? = nil, geography: String? = nil) {
            self.provider = provider
            self.geography = geography
        }
    }
}

extension OpenAI.AuditLog.GroupCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var groupName: String?

        public init(groupName: String? = nil) {
            self.groupName = groupName
        }
    }
}

extension OpenAI.AuditLog.GroupUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangesRequested: Hashable, Sendable, JSON.Coded {
        public var groupName: String?

        public init(groupName: String? = nil) {
            self.groupName = groupName
        }
    }
}

extension OpenAI.AuditLog.InviteSent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var role: String?

        public init(email: String? = nil, role: String? = nil) {
            self.email = email
            self.role = role
        }
    }
}

extension OpenAI.AuditLog.IpAllowlistConfigActivated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configs: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension OpenAI.AuditLog.IpAllowlistConfigDeactivated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configs: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension OpenAI.AuditLog.OrganizationUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangesRequested: Hashable, Sendable, JSON.Coded {
        public var title: String?
        public var description: String?
        public var name: String?
        public var threadsUiVisibility: String?
        public var usageDashboardVisibility: String?
        public var apiCallLogging: String?
        public var apiCallLoggingProjectIds: String?

        public init(
            title: String? = nil,
            description: String? = nil,
            name: String? = nil,
            threadsUiVisibility: String? = nil,
            usageDashboardVisibility: String? = nil,
            apiCallLogging: String? = nil,
            apiCallLoggingProjectIds: String? = nil
        ) {
            self.title = title
            self.description = description
            self.name = name
            self.threadsUiVisibility = threadsUiVisibility
            self.usageDashboardVisibility = usageDashboardVisibility
            self.apiCallLogging = apiCallLogging
            self.apiCallLoggingProjectIds = apiCallLoggingProjectIds
        }
    }
}

extension OpenAI.AuditLog.ProjectCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var title: String?

        public init(name: String? = nil, title: String? = nil) {
            self.name = name
            self.title = title
        }
    }
}

extension OpenAI.AuditLog.ProjectUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangesRequested: Hashable, Sendable, JSON.Coded {
        public var title: String?

        public init(title: String? = nil) {
            self.title = title
        }
    }
}

extension OpenAI.AuditLog.RateLimitUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangesRequested: Hashable, Sendable, JSON.Coded {
        @Named("max_requests_per_1_minute")
        public var maxRequestsPer1Minute: Int64?
        @Named("max_tokens_per_1_minute")
        public var maxTokensPer1Minute: Int64?
        @Named("max_images_per_1_minute")
        public var maxImagesPer1Minute: Int64?
        @Named("max_audio_megabytes_per_1_minute")
        public var maxAudioMegabytesPer1Minute: Int64?
        @Named("max_requests_per_1_day")
        public var maxRequestsPer1Day: Int64?
        @Named("batch_1_day_max_input_tokens")
        public var batch1DayMaxInputTokens: Int64?

        public init(
            maxRequestsPer1Minute: Int64? = nil,
            maxTokensPer1Minute: Int64? = nil,
            maxImagesPer1Minute: Int64? = nil,
            maxAudioMegabytesPer1Minute: Int64? = nil,
            maxRequestsPer1Day: Int64? = nil,
            batch1DayMaxInputTokens: Int64? = nil
        ) {
            self.maxRequestsPer1Minute = maxRequestsPer1Minute
            self.maxTokensPer1Minute = maxTokensPer1Minute
            self.maxImagesPer1Minute = maxImagesPer1Minute
            self.maxAudioMegabytesPer1Minute = maxAudioMegabytesPer1Minute
            self.maxRequestsPer1Day = maxRequestsPer1Day
            self.batch1DayMaxInputTokens = batch1DayMaxInputTokens
        }
    }
}

extension OpenAI.AuditLog.RoleUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangesRequested: Hashable, Sendable, JSON.Coded {
        public var roleName: String?
        public var resourceId: String?
        public var resourceType: String?
        public var permissionsAdded: [String]?
        public var permissionsRemoved: [String]?
        public var description: String?
        public var metadata: JSON?

        public init(
            roleName: String? = nil,
            resourceId: String? = nil,
            resourceType: String? = nil,
            permissionsAdded: [String]? = nil,
            permissionsRemoved: [String]? = nil,
            description: String? = nil,
            metadata: JSON? = nil
        ) {
            self.roleName = roleName
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.permissionsAdded = permissionsAdded
            self.permissionsRemoved = permissionsRemoved
            self.description = description
            self.metadata = metadata
        }
    }
}

extension OpenAI.AuditLog.RoleBoundToResource {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case roleToggle
        case roleConnectorUpdate
        case roleDelete
        case workspacePermissions
        case connectorPublish
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "role_toggle": .roleToggle
                case "role_connector_update": .roleConnectorUpdate
                case "role_delete": .roleDelete
                case "workspace_permissions": .workspacePermissions
                case "connector_publish": .connectorPublish
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .roleToggle: "role_toggle"
            case .roleConnectorUpdate: "role_connector_update"
            case .roleDelete: "role_delete"
            case .workspacePermissions: "workspace_permissions"
            case .connectorPublish: "connector_publish"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.AuditLog.RoleUnboundFromResource {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case roleToggle
        case roleConnectorUpdate
        case roleDelete
        case workspacePermissions
        case connectorPublish
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "role_toggle": .roleToggle
                case "role_connector_update": .roleConnectorUpdate
                case "role_delete": .roleDelete
                case "workspace_permissions": .workspacePermissions
                case "connector_publish": .connectorPublish
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .roleToggle: "role_toggle"
            case .roleConnectorUpdate: "role_connector_update"
            case .roleDelete: "role_delete"
            case .workspacePermissions: "workspace_permissions"
            case .connectorPublish: "connector_publish"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.AuditLog.ServiceAccountCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var role: String?

        public init(role: String? = nil) {
            self.role = role
        }
    }
}

extension OpenAI.AuditLog.ServiceAccountUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangesRequested: Hashable, Sendable, JSON.Coded {
        public var role: String?

        public init(role: String? = nil) {
            self.role = role
        }
    }
}

extension OpenAI.AuditLog.UserAdded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var role: String?

        public init(role: String? = nil) {
            self.role = role
        }
    }
}

extension OpenAI.AuditLog.UserUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangesRequested: Hashable, Sendable, JSON.Coded {
        public var role: String?

        public init(role: String? = nil) {
            self.role = role
        }
    }
}

extension OpenAI.AuditLog.CertificatesActivated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Certificates: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension OpenAI.AuditLog.CertificatesDeactivated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Certificates: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension OpenAI.AuditLog {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case apiKeyCreated
        case apiKeyUpdated
        case apiKeyDeleted
        case certificateCreated
        case certificateUpdated
        case certificateDeleted
        case certificatesActivated
        case certificatesDeactivated
        case checkpointPermissionCreated
        case checkpointPermissionDeleted
        case externalKeyRegistered
        case externalKeyRemoved
        case externalStorageRegistered
        case externalStorageRemoved
        case groupCreated
        case groupUpdated
        case groupDeleted
        case inviteSent
        case inviteAccepted
        case inviteDeleted
        case ipAllowlistCreated
        case ipAllowlistUpdated
        case ipAllowlistDeleted
        case ipAllowlistConfigActivated
        case ipAllowlistConfigDeactivated
        case loginSucceeded
        case loginFailed
        case logoutSucceeded
        case logoutFailed
        case organizationUpdated
        case projectCreated
        case projectUpdated
        case projectArchived
        case projectDeleted
        case rateLimitUpdated
        case rateLimitDeleted
        case resourceDeleted
        case tunnelCreated
        case tunnelUpdated
        case tunnelDeleted
        case workloadIdentityProviderCreated
        case workloadIdentityProviderUpdated
        case workloadIdentityProviderDeleted
        case workloadIdentityProviderMappingCreated
        case workloadIdentityProviderMappingUpdated
        case workloadIdentityProviderMappingDeleted
        case roleCreated
        case roleUpdated
        case roleDeleted
        case roleAssignmentCreated
        case roleAssignmentDeleted
        case roleBoundToResource
        case roleUnboundFromResource
        case scimEnabled
        case scimDisabled
        case serviceAccountCreated
        case serviceAccountUpdated
        case serviceAccountDeleted
        case userAdded
        case userUpdated
        case userDeleted
        case tenantMetadataUpdated
        case tenantMicrosoftEntraMappingUpserted
        case tenantMicrosoftEntraMappingDeleted
        case tenantWorkloadIdentityProviderCreated
        case tenantWorkloadIdentityProviderUpdated
        case tenantWorkloadIdentityProviderArchived
        case tenantWorkloadIdentityMappingCreated
        case tenantWorkloadIdentityMappingUpdated
        case tenantWorkloadIdentityMappingArchived
        case tenantWorkloadIdentityBindingCreated
        case tenantWorkloadIdentityPrincipalProvisioned
        case tenantWorkloadIdentityAccessTokenIssued
        case tenantAdminApiKeyCreated
        case tenantAdminApiKeyUpdated
        case tenantAdminApiKeyDeleted
        case tenantProjectApiKeyCreated
        case tenantTrustedAccessBusinessVerificationStarted
        case tenantTrustedAccessApplicationSubmitted
        case tenantChatgptAccessTokenRevoked
        case tenantMigrationCompleted
        case tenantSsoMigrated
        case tenantDomainsMigrated
        case tenantSsoConnectionCreated
        case tenantSsoConnectionUpdated
        case tenantSsoConnectionDeleted
        case tenantSsoConnectionSetupStarted
        case tenantPolicyCreated
        case tenantPolicyUpdated
        case tenantPolicyDeleted
        case tenantPolicyAttached
        case tenantPolicyDetached
        case tenantPrincipalAuthenticationPolicyResolved
        case tenantScimSetupStarted
        case tenantScimDeletionRequested
        case tenantScimDirectoryCreated
        case tenantProductAccessPolicyUpdated
        case tenantResourceShareGrantCreated
        case tenantResourceShareGrantUpdated
        case tenantResourceShareGrantAccepted
        case tenantResourceShareGrantDeclined
        case tenantResourceShareGrantRevoked
        case tenantResourceShareGrantDeleted
        case tenantServiceAccountUpdated
        case tenantServiceAccountDeleted
        case tenantServiceAccountTokenRevoked
        case tenantBillingOverageLimitUpdated
        case tenantBillingAlertsUpdated
        case tenantBillingInfoUpdated
        case tenantUsageLimitWorkspaceUpdated
        case tenantUsageLimitGroupUpdated
        case tenantUsageLimitUserUpdated
        case tenantUsageLimitIncreaseRequestUpdated
        case tenantUsageLimitIncreaseRequestResolved
        case tenantGroupCreated
        case tenantGroupUpdated
        case tenantGroupDeleted
        case tenantGroupMemberAdded
        case tenantGroupMemberRemoved
        case tenantMigrationRolloutStatusUpdated
        case tenantMigrationRolloutTierUpdated
        case tenantRoleMetadataUpdated
        case tenantCustomRoleCreated
        case tenantCustomRoleUpdated
        case tenantCustomRoleDeleted
        case tenantRoleAssignmentCreated
        case tenantRoleAssignmentDeleted
        case tenantResourceRoleAssignmentCreated
        case tenantResourceRoleAssignmentDeleted
        case tenantResourceAccessUpdated
        case tenantResourceAccessDeleted
        case tenantAdsAccountOnboardingRedemption
        case tenantSessionPolicyCreated
        case tenantSessionPolicyUpdated
        case tenantSessionPolicyDeleted
        case tenantSessionRevocationStarted
        case tenantThirdPartyAppPolicyUpdated
        case tenantUserAdded
        case tenantUserUpdated
        case tenantUserRemoved
        case tenantUserLookedUp
        case tenantUserInvited
        case tenantMembershipRevoked
        case tenantApiOrganizationInviteUpserted
        case tenantApiOrganizationInviteDeleted
        case tenantChatgptWorkspaceInviteUpserted
        case tenantMembershipAccepted
        case tenantMembershipDeclined
        case tenantWorkspaceInviteEmailSettingsUpdated
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "api_key.created": .apiKeyCreated
                case "api_key.updated": .apiKeyUpdated
                case "api_key.deleted": .apiKeyDeleted
                case "certificate.created": .certificateCreated
                case "certificate.updated": .certificateUpdated
                case "certificate.deleted": .certificateDeleted
                case "certificates.activated": .certificatesActivated
                case "certificates.deactivated": .certificatesDeactivated
                case "checkpoint.permission.created": .checkpointPermissionCreated
                case "checkpoint.permission.deleted": .checkpointPermissionDeleted
                case "external_key.registered": .externalKeyRegistered
                case "external_key.removed": .externalKeyRemoved
                case "external_storage.registered": .externalStorageRegistered
                case "external_storage.removed": .externalStorageRemoved
                case "group.created": .groupCreated
                case "group.updated": .groupUpdated
                case "group.deleted": .groupDeleted
                case "invite.sent": .inviteSent
                case "invite.accepted": .inviteAccepted
                case "invite.deleted": .inviteDeleted
                case "ip_allowlist.created": .ipAllowlistCreated
                case "ip_allowlist.updated": .ipAllowlistUpdated
                case "ip_allowlist.deleted": .ipAllowlistDeleted
                case "ip_allowlist.config.activated": .ipAllowlistConfigActivated
                case "ip_allowlist.config.deactivated": .ipAllowlistConfigDeactivated
                case "login.succeeded": .loginSucceeded
                case "login.failed": .loginFailed
                case "logout.succeeded": .logoutSucceeded
                case "logout.failed": .logoutFailed
                case "organization.updated": .organizationUpdated
                case "project.created": .projectCreated
                case "project.updated": .projectUpdated
                case "project.archived": .projectArchived
                case "project.deleted": .projectDeleted
                case "rate_limit.updated": .rateLimitUpdated
                case "rate_limit.deleted": .rateLimitDeleted
                case "resource.deleted": .resourceDeleted
                case "tunnel.created": .tunnelCreated
                case "tunnel.updated": .tunnelUpdated
                case "tunnel.deleted": .tunnelDeleted
                case "workload_identity_provider.created": .workloadIdentityProviderCreated
                case "workload_identity_provider.updated": .workloadIdentityProviderUpdated
                case "workload_identity_provider.deleted": .workloadIdentityProviderDeleted
                case "workload_identity_provider_mapping.created": .workloadIdentityProviderMappingCreated
                case "workload_identity_provider_mapping.updated": .workloadIdentityProviderMappingUpdated
                case "workload_identity_provider_mapping.deleted": .workloadIdentityProviderMappingDeleted
                case "role.created": .roleCreated
                case "role.updated": .roleUpdated
                case "role.deleted": .roleDeleted
                case "role.assignment.created": .roleAssignmentCreated
                case "role.assignment.deleted": .roleAssignmentDeleted
                case "role.bound_to_resource": .roleBoundToResource
                case "role.unbound_from_resource": .roleUnboundFromResource
                case "scim.enabled": .scimEnabled
                case "scim.disabled": .scimDisabled
                case "service_account.created": .serviceAccountCreated
                case "service_account.updated": .serviceAccountUpdated
                case "service_account.deleted": .serviceAccountDeleted
                case "user.added": .userAdded
                case "user.updated": .userUpdated
                case "user.deleted": .userDeleted
                case "tenant.metadata.updated": .tenantMetadataUpdated
                case "tenant.microsoft_entra_mapping.upserted": .tenantMicrosoftEntraMappingUpserted
                case "tenant.microsoft_entra_mapping.deleted": .tenantMicrosoftEntraMappingDeleted
                case "tenant.workload_identity.provider.created": .tenantWorkloadIdentityProviderCreated
                case "tenant.workload_identity.provider.updated": .tenantWorkloadIdentityProviderUpdated
                case "tenant.workload_identity.provider.archived": .tenantWorkloadIdentityProviderArchived
                case "tenant.workload_identity.mapping.created": .tenantWorkloadIdentityMappingCreated
                case "tenant.workload_identity.mapping.updated": .tenantWorkloadIdentityMappingUpdated
                case "tenant.workload_identity.mapping.archived": .tenantWorkloadIdentityMappingArchived
                case "tenant.workload_identity.binding.created": .tenantWorkloadIdentityBindingCreated
                case "tenant.workload_identity.principal.provisioned": .tenantWorkloadIdentityPrincipalProvisioned
                case "tenant.workload_identity.access_token.issued": .tenantWorkloadIdentityAccessTokenIssued
                case "tenant.admin_api_key.created": .tenantAdminApiKeyCreated
                case "tenant.admin_api_key.updated": .tenantAdminApiKeyUpdated
                case "tenant.admin_api_key.deleted": .tenantAdminApiKeyDeleted
                case "tenant.project_api_key.created": .tenantProjectApiKeyCreated
                case "tenant.trusted_access.business_verification.started": .tenantTrustedAccessBusinessVerificationStarted
                case "tenant.trusted_access.application.submitted": .tenantTrustedAccessApplicationSubmitted
                case "tenant.chatgpt_access_token.revoked": .tenantChatgptAccessTokenRevoked
                case "tenant.migration.completed": .tenantMigrationCompleted
                case "tenant.sso.migrated": .tenantSsoMigrated
                case "tenant.domains.migrated": .tenantDomainsMigrated
                case "tenant.sso_connection.created": .tenantSsoConnectionCreated
                case "tenant.sso_connection.updated": .tenantSsoConnectionUpdated
                case "tenant.sso_connection.deleted": .tenantSsoConnectionDeleted
                case "tenant.sso_connection.setup.started": .tenantSsoConnectionSetupStarted
                case "tenant.policy.created": .tenantPolicyCreated
                case "tenant.policy.updated": .tenantPolicyUpdated
                case "tenant.policy.deleted": .tenantPolicyDeleted
                case "tenant.policy.attached": .tenantPolicyAttached
                case "tenant.policy.detached": .tenantPolicyDetached
                case "tenant.principal_authentication_policy.resolved": .tenantPrincipalAuthenticationPolicyResolved
                case "tenant.scim.setup.started": .tenantScimSetupStarted
                case "tenant.scim.deletion.requested": .tenantScimDeletionRequested
                case "tenant.scim.directory.created": .tenantScimDirectoryCreated
                case "tenant.product_access_policy.updated": .tenantProductAccessPolicyUpdated
                case "tenant.resource_share_grant.created": .tenantResourceShareGrantCreated
                case "tenant.resource_share_grant.updated": .tenantResourceShareGrantUpdated
                case "tenant.resource_share_grant.accepted": .tenantResourceShareGrantAccepted
                case "tenant.resource_share_grant.declined": .tenantResourceShareGrantDeclined
                case "tenant.resource_share_grant.revoked": .tenantResourceShareGrantRevoked
                case "tenant.resource_share_grant.deleted": .tenantResourceShareGrantDeleted
                case "tenant.service_account.updated": .tenantServiceAccountUpdated
                case "tenant.service_account.deleted": .tenantServiceAccountDeleted
                case "tenant.service_account.token.revoked": .tenantServiceAccountTokenRevoked
                case "tenant.billing.overage_limit.updated": .tenantBillingOverageLimitUpdated
                case "tenant.billing.alerts.updated": .tenantBillingAlertsUpdated
                case "tenant.billing.info.updated": .tenantBillingInfoUpdated
                case "tenant.usage_limit.workspace.updated": .tenantUsageLimitWorkspaceUpdated
                case "tenant.usage_limit.group.updated": .tenantUsageLimitGroupUpdated
                case "tenant.usage_limit.user.updated": .tenantUsageLimitUserUpdated
                case "tenant.usage_limit.increase_request.updated": .tenantUsageLimitIncreaseRequestUpdated
                case "tenant.usage_limit.increase_request.resolved": .tenantUsageLimitIncreaseRequestResolved
                case "tenant.group.created": .tenantGroupCreated
                case "tenant.group.updated": .tenantGroupUpdated
                case "tenant.group.deleted": .tenantGroupDeleted
                case "tenant.group.member.added": .tenantGroupMemberAdded
                case "tenant.group.member.removed": .tenantGroupMemberRemoved
                case "tenant.migration_rollout.status.updated": .tenantMigrationRolloutStatusUpdated
                case "tenant.migration_rollout.tier.updated": .tenantMigrationRolloutTierUpdated
                case "tenant.role.metadata.updated": .tenantRoleMetadataUpdated
                case "tenant.custom_role.created": .tenantCustomRoleCreated
                case "tenant.custom_role.updated": .tenantCustomRoleUpdated
                case "tenant.custom_role.deleted": .tenantCustomRoleDeleted
                case "tenant.role_assignment.created": .tenantRoleAssignmentCreated
                case "tenant.role_assignment.deleted": .tenantRoleAssignmentDeleted
                case "tenant.resource_role_assignment.created": .tenantResourceRoleAssignmentCreated
                case "tenant.resource_role_assignment.deleted": .tenantResourceRoleAssignmentDeleted
                case "tenant.resource_access.updated": .tenantResourceAccessUpdated
                case "tenant.resource_access.deleted": .tenantResourceAccessDeleted
                case "tenant.ads_account.onboarding.redemption": .tenantAdsAccountOnboardingRedemption
                case "tenant.session_policy.created": .tenantSessionPolicyCreated
                case "tenant.session_policy.updated": .tenantSessionPolicyUpdated
                case "tenant.session_policy.deleted": .tenantSessionPolicyDeleted
                case "tenant.session_revocation.started": .tenantSessionRevocationStarted
                case "tenant.third_party_app_policy.updated": .tenantThirdPartyAppPolicyUpdated
                case "tenant.user.added": .tenantUserAdded
                case "tenant.user.updated": .tenantUserUpdated
                case "tenant.user.removed": .tenantUserRemoved
                case "tenant.user.looked_up": .tenantUserLookedUp
                case "tenant.user.invited": .tenantUserInvited
                case "tenant.membership.revoked": .tenantMembershipRevoked
                case "tenant.api_organization_invite.upserted": .tenantApiOrganizationInviteUpserted
                case "tenant.api_organization_invite.deleted": .tenantApiOrganizationInviteDeleted
                case "tenant.chatgpt_workspace_invite.upserted": .tenantChatgptWorkspaceInviteUpserted
                case "tenant.membership.accepted": .tenantMembershipAccepted
                case "tenant.membership.declined": .tenantMembershipDeclined
                case "tenant.workspace_invite_email_settings.updated": .tenantWorkspaceInviteEmailSettingsUpdated
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .apiKeyCreated: "api_key.created"
            case .apiKeyUpdated: "api_key.updated"
            case .apiKeyDeleted: "api_key.deleted"
            case .certificateCreated: "certificate.created"
            case .certificateUpdated: "certificate.updated"
            case .certificateDeleted: "certificate.deleted"
            case .certificatesActivated: "certificates.activated"
            case .certificatesDeactivated: "certificates.deactivated"
            case .checkpointPermissionCreated: "checkpoint.permission.created"
            case .checkpointPermissionDeleted: "checkpoint.permission.deleted"
            case .externalKeyRegistered: "external_key.registered"
            case .externalKeyRemoved: "external_key.removed"
            case .externalStorageRegistered: "external_storage.registered"
            case .externalStorageRemoved: "external_storage.removed"
            case .groupCreated: "group.created"
            case .groupUpdated: "group.updated"
            case .groupDeleted: "group.deleted"
            case .inviteSent: "invite.sent"
            case .inviteAccepted: "invite.accepted"
            case .inviteDeleted: "invite.deleted"
            case .ipAllowlistCreated: "ip_allowlist.created"
            case .ipAllowlistUpdated: "ip_allowlist.updated"
            case .ipAllowlistDeleted: "ip_allowlist.deleted"
            case .ipAllowlistConfigActivated: "ip_allowlist.config.activated"
            case .ipAllowlistConfigDeactivated: "ip_allowlist.config.deactivated"
            case .loginSucceeded: "login.succeeded"
            case .loginFailed: "login.failed"
            case .logoutSucceeded: "logout.succeeded"
            case .logoutFailed: "logout.failed"
            case .organizationUpdated: "organization.updated"
            case .projectCreated: "project.created"
            case .projectUpdated: "project.updated"
            case .projectArchived: "project.archived"
            case .projectDeleted: "project.deleted"
            case .rateLimitUpdated: "rate_limit.updated"
            case .rateLimitDeleted: "rate_limit.deleted"
            case .resourceDeleted: "resource.deleted"
            case .tunnelCreated: "tunnel.created"
            case .tunnelUpdated: "tunnel.updated"
            case .tunnelDeleted: "tunnel.deleted"
            case .workloadIdentityProviderCreated: "workload_identity_provider.created"
            case .workloadIdentityProviderUpdated: "workload_identity_provider.updated"
            case .workloadIdentityProviderDeleted: "workload_identity_provider.deleted"
            case .workloadIdentityProviderMappingCreated: "workload_identity_provider_mapping.created"
            case .workloadIdentityProviderMappingUpdated: "workload_identity_provider_mapping.updated"
            case .workloadIdentityProviderMappingDeleted: "workload_identity_provider_mapping.deleted"
            case .roleCreated: "role.created"
            case .roleUpdated: "role.updated"
            case .roleDeleted: "role.deleted"
            case .roleAssignmentCreated: "role.assignment.created"
            case .roleAssignmentDeleted: "role.assignment.deleted"
            case .roleBoundToResource: "role.bound_to_resource"
            case .roleUnboundFromResource: "role.unbound_from_resource"
            case .scimEnabled: "scim.enabled"
            case .scimDisabled: "scim.disabled"
            case .serviceAccountCreated: "service_account.created"
            case .serviceAccountUpdated: "service_account.updated"
            case .serviceAccountDeleted: "service_account.deleted"
            case .userAdded: "user.added"
            case .userUpdated: "user.updated"
            case .userDeleted: "user.deleted"
            case .tenantMetadataUpdated: "tenant.metadata.updated"
            case .tenantMicrosoftEntraMappingUpserted: "tenant.microsoft_entra_mapping.upserted"
            case .tenantMicrosoftEntraMappingDeleted: "tenant.microsoft_entra_mapping.deleted"
            case .tenantWorkloadIdentityProviderCreated: "tenant.workload_identity.provider.created"
            case .tenantWorkloadIdentityProviderUpdated: "tenant.workload_identity.provider.updated"
            case .tenantWorkloadIdentityProviderArchived: "tenant.workload_identity.provider.archived"
            case .tenantWorkloadIdentityMappingCreated: "tenant.workload_identity.mapping.created"
            case .tenantWorkloadIdentityMappingUpdated: "tenant.workload_identity.mapping.updated"
            case .tenantWorkloadIdentityMappingArchived: "tenant.workload_identity.mapping.archived"
            case .tenantWorkloadIdentityBindingCreated: "tenant.workload_identity.binding.created"
            case .tenantWorkloadIdentityPrincipalProvisioned: "tenant.workload_identity.principal.provisioned"
            case .tenantWorkloadIdentityAccessTokenIssued: "tenant.workload_identity.access_token.issued"
            case .tenantAdminApiKeyCreated: "tenant.admin_api_key.created"
            case .tenantAdminApiKeyUpdated: "tenant.admin_api_key.updated"
            case .tenantAdminApiKeyDeleted: "tenant.admin_api_key.deleted"
            case .tenantProjectApiKeyCreated: "tenant.project_api_key.created"
            case .tenantTrustedAccessBusinessVerificationStarted: "tenant.trusted_access.business_verification.started"
            case .tenantTrustedAccessApplicationSubmitted: "tenant.trusted_access.application.submitted"
            case .tenantChatgptAccessTokenRevoked: "tenant.chatgpt_access_token.revoked"
            case .tenantMigrationCompleted: "tenant.migration.completed"
            case .tenantSsoMigrated: "tenant.sso.migrated"
            case .tenantDomainsMigrated: "tenant.domains.migrated"
            case .tenantSsoConnectionCreated: "tenant.sso_connection.created"
            case .tenantSsoConnectionUpdated: "tenant.sso_connection.updated"
            case .tenantSsoConnectionDeleted: "tenant.sso_connection.deleted"
            case .tenantSsoConnectionSetupStarted: "tenant.sso_connection.setup.started"
            case .tenantPolicyCreated: "tenant.policy.created"
            case .tenantPolicyUpdated: "tenant.policy.updated"
            case .tenantPolicyDeleted: "tenant.policy.deleted"
            case .tenantPolicyAttached: "tenant.policy.attached"
            case .tenantPolicyDetached: "tenant.policy.detached"
            case .tenantPrincipalAuthenticationPolicyResolved: "tenant.principal_authentication_policy.resolved"
            case .tenantScimSetupStarted: "tenant.scim.setup.started"
            case .tenantScimDeletionRequested: "tenant.scim.deletion.requested"
            case .tenantScimDirectoryCreated: "tenant.scim.directory.created"
            case .tenantProductAccessPolicyUpdated: "tenant.product_access_policy.updated"
            case .tenantResourceShareGrantCreated: "tenant.resource_share_grant.created"
            case .tenantResourceShareGrantUpdated: "tenant.resource_share_grant.updated"
            case .tenantResourceShareGrantAccepted: "tenant.resource_share_grant.accepted"
            case .tenantResourceShareGrantDeclined: "tenant.resource_share_grant.declined"
            case .tenantResourceShareGrantRevoked: "tenant.resource_share_grant.revoked"
            case .tenantResourceShareGrantDeleted: "tenant.resource_share_grant.deleted"
            case .tenantServiceAccountUpdated: "tenant.service_account.updated"
            case .tenantServiceAccountDeleted: "tenant.service_account.deleted"
            case .tenantServiceAccountTokenRevoked: "tenant.service_account.token.revoked"
            case .tenantBillingOverageLimitUpdated: "tenant.billing.overage_limit.updated"
            case .tenantBillingAlertsUpdated: "tenant.billing.alerts.updated"
            case .tenantBillingInfoUpdated: "tenant.billing.info.updated"
            case .tenantUsageLimitWorkspaceUpdated: "tenant.usage_limit.workspace.updated"
            case .tenantUsageLimitGroupUpdated: "tenant.usage_limit.group.updated"
            case .tenantUsageLimitUserUpdated: "tenant.usage_limit.user.updated"
            case .tenantUsageLimitIncreaseRequestUpdated: "tenant.usage_limit.increase_request.updated"
            case .tenantUsageLimitIncreaseRequestResolved: "tenant.usage_limit.increase_request.resolved"
            case .tenantGroupCreated: "tenant.group.created"
            case .tenantGroupUpdated: "tenant.group.updated"
            case .tenantGroupDeleted: "tenant.group.deleted"
            case .tenantGroupMemberAdded: "tenant.group.member.added"
            case .tenantGroupMemberRemoved: "tenant.group.member.removed"
            case .tenantMigrationRolloutStatusUpdated: "tenant.migration_rollout.status.updated"
            case .tenantMigrationRolloutTierUpdated: "tenant.migration_rollout.tier.updated"
            case .tenantRoleMetadataUpdated: "tenant.role.metadata.updated"
            case .tenantCustomRoleCreated: "tenant.custom_role.created"
            case .tenantCustomRoleUpdated: "tenant.custom_role.updated"
            case .tenantCustomRoleDeleted: "tenant.custom_role.deleted"
            case .tenantRoleAssignmentCreated: "tenant.role_assignment.created"
            case .tenantRoleAssignmentDeleted: "tenant.role_assignment.deleted"
            case .tenantResourceRoleAssignmentCreated: "tenant.resource_role_assignment.created"
            case .tenantResourceRoleAssignmentDeleted: "tenant.resource_role_assignment.deleted"
            case .tenantResourceAccessUpdated: "tenant.resource_access.updated"
            case .tenantResourceAccessDeleted: "tenant.resource_access.deleted"
            case .tenantAdsAccountOnboardingRedemption: "tenant.ads_account.onboarding.redemption"
            case .tenantSessionPolicyCreated: "tenant.session_policy.created"
            case .tenantSessionPolicyUpdated: "tenant.session_policy.updated"
            case .tenantSessionPolicyDeleted: "tenant.session_policy.deleted"
            case .tenantSessionRevocationStarted: "tenant.session_revocation.started"
            case .tenantThirdPartyAppPolicyUpdated: "tenant.third_party_app_policy.updated"
            case .tenantUserAdded: "tenant.user.added"
            case .tenantUserUpdated: "tenant.user.updated"
            case .tenantUserRemoved: "tenant.user.removed"
            case .tenantUserLookedUp: "tenant.user.looked_up"
            case .tenantUserInvited: "tenant.user.invited"
            case .tenantMembershipRevoked: "tenant.membership.revoked"
            case .tenantApiOrganizationInviteUpserted: "tenant.api_organization_invite.upserted"
            case .tenantApiOrganizationInviteDeleted: "tenant.api_organization_invite.deleted"
            case .tenantChatgptWorkspaceInviteUpserted: "tenant.chatgpt_workspace_invite.upserted"
            case .tenantMembershipAccepted: "tenant.membership.accepted"
            case .tenantMembershipDeclined: "tenant.membership.declined"
            case .tenantWorkspaceInviteEmailSettingsUpdated: "tenant.workspace_invite_email_settings.updated"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyCreated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var data: OpenAI.AuditLog.ApiKeyCreated.Data?

        public init(id: String? = nil, data: OpenAI.AuditLog.ApiKeyCreated.Data? = nil) {
            self.id = id
            self.data = data
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyUpdated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var changesRequested: OpenAI.AuditLog.ApiKeyUpdated.ChangesRequested?

        public init(id: String? = nil, changesRequested: OpenAI.AuditLog.ApiKeyUpdated.ChangesRequested? = nil) {
            self.id = id
            self.changesRequested = changesRequested
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyDeleted: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckpointPermissionCreated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var data: OpenAI.AuditLog.CheckpointPermissionCreated.Data?

        public init(id: String? = nil, data: OpenAI.AuditLog.CheckpointPermissionCreated.Data? = nil) {
            self.id = id
            self.data = data
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CheckpointPermissionDeleted: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalKeyRegistered: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var data: JSON?

        public init(id: String? = nil, data: JSON? = nil) {
            self.id = id
            self.data = data
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalKeyRemoved: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalStorageRegistered: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var data: OpenAI.AuditLog.ExternalStorageRegistered.Data?

        public init(id: String? = nil, data: OpenAI.AuditLog.ExternalStorageRegistered.Data? = nil) {
            self.id = id
            self.data = data
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalStorageRemoved: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupCreated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var data: OpenAI.AuditLog.GroupCreated.Data?

        public init(id: String? = nil, data: OpenAI.AuditLog.GroupCreated.Data? = nil) {
            self.id = id
            self.data = data
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupUpdated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var changesRequested: OpenAI.AuditLog.GroupUpdated.ChangesRequested?

        public init(id: String? = nil, changesRequested: OpenAI.AuditLog.GroupUpdated.ChangesRequested? = nil) {
            self.id = id
            self.changesRequested = changesRequested
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupDeleted: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimEnabled: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimDisabled: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InviteSent: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var data: OpenAI.AuditLog.InviteSent.Data?

        public init(id: String? = nil, data: OpenAI.AuditLog.InviteSent.Data? = nil) {
            self.id = id
            self.data = data
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InviteAccepted: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InviteDeleted: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpAllowlistCreated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var allowedIps: [String]?

        public init(id: String? = nil, name: String? = nil, allowedIps: [String]? = nil) {
            self.id = id
            self.name = name
            self.allowedIps = allowedIps
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpAllowlistUpdated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var allowedIps: [String]?

        public init(id: String? = nil, allowedIps: [String]? = nil) {
            self.id = id
            self.allowedIps = allowedIps
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpAllowlistDeleted: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var allowedIps: [String]?

        public init(id: String? = nil, name: String? = nil, allowedIps: [String]? = nil) {
            self.id = id
            self.name = name
            self.allowedIps = allowedIps
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpAllowlistConfigActivated: Hashable, Sendable, JSON.Coded {
        public var configs: [OpenAI.AuditLog.IpAllowlistConfigActivated.Configs]?

        public init(configs: [OpenAI.AuditLog.IpAllowlistConfigActivated.Configs]? = nil) {
            self.configs = configs
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IpAllowlistConfigDeactivated: Hashable, Sendable, JSON.Coded {
        public var configs: [OpenAI.AuditLog.IpAllowlistConfigDeactivated.Configs]?

        public init(configs: [OpenAI.AuditLog.IpAllowlistConfigDeactivated.Configs]? = nil) {
            self.configs = configs
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginFailed: Hashable, Sendable, JSON.Coded {
        public var errorCode: String?
        public var errorMessage: String?

        public init(errorCode: String? = nil, errorMessage: String? = nil) {
            self.errorCode = errorCode
            self.errorMessage = errorMessage
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogoutFailed: Hashable, Sendable, JSON.Coded {
        public var errorCode: String?
        public var errorMessage: String?

        public init(errorCode: String? = nil, errorMessage: String? = nil) {
            self.errorCode = errorCode
            self.errorMessage = errorMessage
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationUpdated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var changesRequested: OpenAI.AuditLog.OrganizationUpdated.ChangesRequested?

        public init(id: String? = nil, changesRequested: OpenAI.AuditLog.OrganizationUpdated.ChangesRequested? = nil) {
            self.id = id
            self.changesRequested = changesRequested
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectCreated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var data: OpenAI.AuditLog.ProjectCreated.Data?

        public init(id: String? = nil, data: OpenAI.AuditLog.ProjectCreated.Data? = nil) {
            self.id = id
            self.data = data
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectUpdated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var changesRequested: OpenAI.AuditLog.ProjectUpdated.ChangesRequested?

        public init(id: String? = nil, changesRequested: OpenAI.AuditLog.ProjectUpdated.ChangesRequested? = nil) {
            self.id = id
            self.changesRequested = changesRequested
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectArchived: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectDeleted: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitUpdated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var changesRequested: OpenAI.AuditLog.RateLimitUpdated.ChangesRequested?

        public init(id: String? = nil, changesRequested: OpenAI.AuditLog.RateLimitUpdated.ChangesRequested? = nil) {
            self.id = id
            self.changesRequested = changesRequested
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateLimitDeleted: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleCreated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var roleName: String?
        public var permissions: [String]?
        public var resourceType: String?
        public var resourceId: String?

        public init(id: String? = nil, roleName: String? = nil, permissions: [String]? = nil, resourceType: String? = nil, resourceId: String? = nil) {
            self.id = id
            self.roleName = roleName
            self.permissions = permissions
            self.resourceType = resourceType
            self.resourceId = resourceId
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleUpdated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var changesRequested: OpenAI.AuditLog.RoleUpdated.ChangesRequested?

        public init(id: String? = nil, changesRequested: OpenAI.AuditLog.RoleUpdated.ChangesRequested? = nil) {
            self.id = id
            self.changesRequested = changesRequested
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleDeleted: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleAssignmentCreated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var principalId: String?
        public var principalType: String?
        public var resourceId: String?
        public var resourceType: String?

        public init(id: String? = nil, principalId: String? = nil, principalType: String? = nil, resourceId: String? = nil, resourceType: String? = nil) {
            self.id = id
            self.principalId = principalId
            self.principalType = principalType
            self.resourceId = resourceId
            self.resourceType = resourceType
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleAssignmentDeleted: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var principalId: String?
        public var principalType: String?
        public var resourceId: String?
        public var resourceType: String?

        public init(id: String? = nil, principalId: String? = nil, principalType: String? = nil, resourceId: String? = nil, resourceType: String? = nil) {
            self.id = id
            self.principalId = principalId
            self.principalType = principalType
            self.resourceId = resourceId
            self.resourceType = resourceType
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleBoundToResource: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var roleId: String?
        public var resourceId: String?
        public var resourceType: String?
        public var permissions: [String]?
        public var workspaceId: String?
        public var connectorId: String?
        public var connectorName: String?
        public var enabled: Bool?
        public var source: OpenAI.AuditLog.RoleBoundToResource.Source?

        public init(
            id: String? = nil,
            roleId: String? = nil,
            resourceId: String? = nil,
            resourceType: String? = nil,
            permissions: [String]? = nil,
            workspaceId: String? = nil,
            connectorId: String? = nil,
            connectorName: String? = nil,
            enabled: Bool? = nil,
            source: OpenAI.AuditLog.RoleBoundToResource.Source? = nil
        ) {
            self.id = id
            self.roleId = roleId
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.permissions = permissions
            self.workspaceId = workspaceId
            self.connectorId = connectorId
            self.connectorName = connectorName
            self.enabled = enabled
            self.source = source
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleUnboundFromResource: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var roleId: String?
        public var resourceId: String?
        public var resourceType: String?
        public var permissions: [String]?
        public var workspaceId: String?
        public var connectorId: String?
        public var connectorName: String?
        public var enabled: Bool?
        public var source: OpenAI.AuditLog.RoleUnboundFromResource.Source?

        public init(
            id: String? = nil,
            roleId: String? = nil,
            resourceId: String? = nil,
            resourceType: String? = nil,
            permissions: [String]? = nil,
            workspaceId: String? = nil,
            connectorId: String? = nil,
            connectorName: String? = nil,
            enabled: Bool? = nil,
            source: OpenAI.AuditLog.RoleUnboundFromResource.Source? = nil
        ) {
            self.id = id
            self.roleId = roleId
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.permissions = permissions
            self.workspaceId = workspaceId
            self.connectorId = connectorId
            self.connectorName = connectorName
            self.enabled = enabled
            self.source = source
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccountCreated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var data: OpenAI.AuditLog.ServiceAccountCreated.Data?

        public init(id: String? = nil, data: OpenAI.AuditLog.ServiceAccountCreated.Data? = nil) {
            self.id = id
            self.data = data
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccountUpdated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var changesRequested: OpenAI.AuditLog.ServiceAccountUpdated.ChangesRequested?

        public init(id: String? = nil, changesRequested: OpenAI.AuditLog.ServiceAccountUpdated.ChangesRequested? = nil) {
            self.id = id
            self.changesRequested = changesRequested
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccountDeleted: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkloadIdentityProviderCreated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var data: JSON?

        public init(id: String? = nil, data: JSON? = nil) {
            self.id = id
            self.data = data
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkloadIdentityProviderUpdated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var changesRequested: JSON?

        public init(id: String? = nil, changesRequested: JSON? = nil) {
            self.id = id
            self.changesRequested = changesRequested
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkloadIdentityProviderDeleted: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkloadIdentityProviderMappingCreated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var identityProviderId: String?
        public var data: JSON?

        public init(id: String? = nil, identityProviderId: String? = nil, data: JSON? = nil) {
            self.id = id
            self.identityProviderId = identityProviderId
            self.data = data
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkloadIdentityProviderMappingUpdated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var identityProviderId: String?
        public var changesRequested: JSON?

        public init(id: String? = nil, identityProviderId: String? = nil, changesRequested: JSON? = nil) {
            self.id = id
            self.identityProviderId = identityProviderId
            self.changesRequested = changesRequested
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkloadIdentityProviderMappingDeleted: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var identityProviderId: String?
        public var projectId: String?
        public var serviceAccountId: String?

        public init(id: String? = nil, identityProviderId: String? = nil, projectId: String? = nil, serviceAccountId: String? = nil) {
            self.id = id
            self.identityProviderId = identityProviderId
            self.projectId = projectId
            self.serviceAccountId = serviceAccountId
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAdded: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var data: OpenAI.AuditLog.UserAdded.Data?

        public init(id: String? = nil, data: OpenAI.AuditLog.UserAdded.Data? = nil) {
            self.id = id
            self.data = data
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserUpdated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var changesRequested: OpenAI.AuditLog.UserUpdated.ChangesRequested?

        public init(id: String? = nil, changesRequested: OpenAI.AuditLog.UserUpdated.ChangesRequested? = nil) {
            self.id = id
            self.changesRequested = changesRequested
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserDeleted: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateCreated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateUpdated: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateDeleted: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var certificate: String?

        public init(id: String? = nil, name: String? = nil, certificate: String? = nil) {
            self.id = id
            self.name = name
            self.certificate = certificate
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatesActivated: Hashable, Sendable, JSON.Coded {
        public var certificates: [OpenAI.AuditLog.CertificatesActivated.Certificates]?

        public init(certificates: [OpenAI.AuditLog.CertificatesActivated.Certificates]? = nil) {
            self.certificates = certificates
        }
    }
}

extension OpenAI.AuditLog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificatesDeactivated: Hashable, Sendable, JSON.Coded {
        public var certificates: [OpenAI.AuditLog.CertificatesDeactivated.Certificates]?

        public init(certificates: [OpenAI.AuditLog.CertificatesDeactivated.Certificates]? = nil) {
            self.certificates = certificates
        }
    }
}
