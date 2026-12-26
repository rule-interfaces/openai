#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import OpenAI_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OpenAIContracts1.Organization.AdminApiKeys.List.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.AdminApiKeys.List.route) }
            Self.record("OpenAIContracts1.Organization.AdminApiKeys.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.AdminApiKeys.Create.route) }
            Self.record("OpenAIContracts1.Organization.AdminApiKeys.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.AdminApiKeys.Get.route) }
            Self.record("OpenAIContracts1.Organization.AdminApiKeys.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.AdminApiKeys.Delete.route) }
            Self.record("OpenAIContracts1.Organization.AuditLogs.List.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.AuditLogs.List.route) }
            Self.record("OpenAIContracts1.Organization.Certificates.Activate.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Certificates.Activate.Create.route) }
            Self.record("OpenAIContracts1.Organization.Certificates.Deactivate.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Certificates.Deactivate.Create.route) }
            Self.record("OpenAIContracts1.Organization.Certificates.List.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Certificates.List.route) }
            Self.record("OpenAIContracts1.Organization.Certificates.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Certificates.Create.route) }
            Self.record("OpenAIContracts1.Organization.Certificates.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Certificates.Get.route) }
            Self.record("OpenAIContracts1.Organization.Certificates.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Certificates.Update.route) }
            Self.record("OpenAIContracts1.Organization.Certificates.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Certificates.Delete.route) }
            Self.record("OpenAIContracts1.Organization.Costs.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Costs.Get.route) }
            Self.record("OpenAIContracts1.Organization.DataRetention.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.DataRetention.Get.route) }
            Self.record("OpenAIContracts1.Organization.DataRetention.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.DataRetention.Update.route) }
            Self.record("OpenAIContracts1.Organization.Groups.Roles.List.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Groups.Roles.List.route) }
            Self.record("OpenAIContracts1.Organization.Groups.Roles.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Groups.Roles.Create.route) }
            Self.record("OpenAIContracts1.Organization.Groups.Roles.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Groups.Roles.Get.route) }
            Self.record("OpenAIContracts1.Organization.Groups.Roles.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Groups.Roles.Delete.route) }
            Self.record("OpenAIContracts1.Organization.Groups.Users.List.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Groups.Users.List.route) }
            Self.record("OpenAIContracts1.Organization.Groups.Users.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Groups.Users.Create.route) }
            Self.record("OpenAIContracts1.Organization.Groups.Users.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Groups.Users.Get.route) }
            Self.record("OpenAIContracts1.Organization.Groups.Users.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Groups.Users.Delete.route) }
            Self.record("OpenAIContracts1.Organization.Groups.List.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Groups.List.route) }
            Self.record("OpenAIContracts1.Organization.Groups.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Groups.Create.route) }
            Self.record("OpenAIContracts1.Organization.Groups.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Groups.Get.route) }
            Self.record("OpenAIContracts1.Organization.Groups.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Groups.Update.route) }
            Self.record("OpenAIContracts1.Organization.Groups.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Groups.Delete.route) }
            Self.record("OpenAIContracts1.Organization.Invites.List.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Invites.List.route) }
            Self.record("OpenAIContracts1.Organization.Invites.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Invites.Create.route) }
            Self.record("OpenAIContracts1.Organization.Invites.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Invites.Get.route) }
            Self.record("OpenAIContracts1.Organization.Invites.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Invites.Delete.route) }
            Self.record("OpenAIContracts1.Organization.Projects.ApiKeys.List.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.ApiKeys.List.route) }
            Self.record("OpenAIContracts1.Organization.Projects.ApiKeys.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.ApiKeys.Get.route) }
            Self.record("OpenAIContracts1.Organization.Projects.ApiKeys.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.ApiKeys.Update.route) }
            Self.record("OpenAIContracts1.Organization.Projects.ApiKeys.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.ApiKeys.Delete.route) }
            Self.record("OpenAIContracts1.Organization.Projects.Certificates.Activate.Create.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.Certificates.Activate.Create.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.Certificates.Deactivate.Create.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.Certificates.Deactivate.Create.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.Certificates.List.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.Certificates.List.route) }
            Self.record("OpenAIContracts1.Organization.Projects.DataRetention.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.DataRetention.Get.route) }
            Self.record("OpenAIContracts1.Organization.Projects.DataRetention.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.DataRetention.Update.route) }
            Self.record("OpenAIContracts1.Organization.Projects.Groups.List.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.Groups.List.route) }
            Self.record("OpenAIContracts1.Organization.Projects.Groups.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.Groups.Create.route) }
            Self.record("OpenAIContracts1.Organization.Projects.Groups.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.Groups.Get.route) }
            Self.record("OpenAIContracts1.Organization.Projects.Groups.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.Groups.Delete.route) }
            Self.record("OpenAIContracts1.Organization.Projects.HostedToolPermissions.Get.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.HostedToolPermissions.Get.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.HostedToolPermissions.Update.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.HostedToolPermissions.Update.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.ModelPermissions.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.ModelPermissions.Get.route) }
            Self.record("OpenAIContracts1.Organization.Projects.ModelPermissions.Update.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.ModelPermissions.Update.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.ModelPermissions.Delete.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.ModelPermissions.Delete.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("OpenAIContracts1.Organization.Projects.RateLimits.List.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.RateLimits.List.route) }
            Self.record("OpenAIContracts1.Organization.Projects.RateLimits.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.RateLimits.Update.route) }
            Self.record("OpenAIContracts1.Organization.Projects.ServiceAccounts.List.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.ServiceAccounts.List.route) }
            Self.record("OpenAIContracts1.Organization.Projects.ServiceAccounts.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.ServiceAccounts.Create.route) }
            Self.record("OpenAIContracts1.Organization.Projects.ServiceAccounts.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.ServiceAccounts.Get.route) }
            Self.record("OpenAIContracts1.Organization.Projects.ServiceAccounts.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.ServiceAccounts.Update.route) }
            Self.record("OpenAIContracts1.Organization.Projects.ServiceAccounts.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.ServiceAccounts.Delete.route) }
            Self.record("OpenAIContracts1.Organization.Projects.ServiceAccounts.ApiKeys.route", expected: 4) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.ServiceAccounts.ApiKeys.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.SpendAlerts.List.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.SpendAlerts.List.route) }
            Self.record("OpenAIContracts1.Organization.Projects.SpendAlerts.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.SpendAlerts.Create.route) }
            Self.record("OpenAIContracts1.Organization.Projects.SpendAlerts.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.SpendAlerts.Get.route) }
            Self.record("OpenAIContracts1.Organization.Projects.SpendAlerts.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.SpendAlerts.Update.route) }
            Self.record("OpenAIContracts1.Organization.Projects.SpendAlerts.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.SpendAlerts.Delete.route) }
            Self.record("OpenAIContracts1.Organization.Projects.Users.GetProjectIdQuery.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.Users.GetProjectIdQuery.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.Users.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.Users.Create.route) }
            Self.record("OpenAIContracts1.Organization.Projects.Users.GetProjectIdUserId.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.Users.GetProjectIdUserId.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.Users.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.Users.Update.route) }
            Self.record("OpenAIContracts1.Organization.Projects.Users.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.Users.Delete.route) }
            Self.record("OpenAIContracts1.Organization.Projects.TextWatermarking.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.TextWatermarking.Get.route) }
            Self.record("OpenAIContracts1.Organization.Projects.TextWatermarking.Update.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.TextWatermarking.Update.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.SpendLimit.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.SpendLimit.Get.route) }
            Self.record("OpenAIContracts1.Organization.Projects.SpendLimit.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.SpendLimit.Update.route) }
            Self.record("OpenAIContracts1.Organization.Projects.SpendLimit.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.SpendLimit.Delete.route) }
            Self.record("OpenAIContracts1.Organization.Projects.ApiKeyExpiryPolicy.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.ApiKeyExpiryPolicy.Get.route) }
            Self.record("OpenAIContracts1.Organization.Projects.ServiceTierSettings.Get.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.ServiceTierSettings.Get.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.ServiceTierSettings.Update.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.ServiceTierSettings.Update.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.Health.Alerts.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.Health.Alerts.Get.route) }
            Self.record("OpenAIContracts1.Organization.Projects.Health.AlertRules.GetProjectIdQuery.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.Health.AlertRules.GetProjectIdQuery.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.Health.AlertRules.Create.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.Health.AlertRules.Create.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.Health.AlertRules.GetProjectIdAlertRuleId.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.Health.AlertRules.GetProjectIdAlertRuleId.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.Health.AlertRules.Update.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.Health.AlertRules.Update.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.Health.AlertRules.Delete.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Projects.Health.AlertRules.Delete.route)
            }
            Self.record("OpenAIContracts1.Organization.Projects.List.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Projects.List.route) }
            Self.record("OpenAIContracts1.Organization.Projects.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Projects.Create.route) }
            Self.record("OpenAIContracts1.Organization.Projects.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Projects.Get.route) }
            Self.record("OpenAIContracts1.Organization.Projects.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Projects.Update.route) }
            Self.record("OpenAIContracts1.Organization.Projects.Archive.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Projects.Archive.route) }
            Self.record("OpenAIContracts1.Organization.Roles.List.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Roles.List.route) }
            Self.record("OpenAIContracts1.Organization.Roles.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Roles.Create.route) }
            Self.record("OpenAIContracts1.Organization.Roles.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Roles.Get.route) }
            Self.record("OpenAIContracts1.Organization.Roles.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Roles.Update.route) }
            Self.record("OpenAIContracts1.Organization.Roles.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Roles.Delete.route) }
            Self.record("OpenAIContracts1.Organization.SpendAlerts.List.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.SpendAlerts.List.route) }
            Self.record("OpenAIContracts1.Organization.SpendAlerts.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.SpendAlerts.Create.route) }
            Self.record("OpenAIContracts1.Organization.SpendAlerts.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.SpendAlerts.Get.route) }
            Self.record("OpenAIContracts1.Organization.SpendAlerts.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.SpendAlerts.Update.route) }
            Self.record("OpenAIContracts1.Organization.SpendAlerts.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.SpendAlerts.Delete.route) }
            Self.record("OpenAIContracts1.Organization.Usage.AudioSpeeches.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Usage.AudioSpeeches.Get.route) }
            Self.record("OpenAIContracts1.Organization.Usage.AudioTranscriptions.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Usage.AudioTranscriptions.Get.route) }
            Self.record("OpenAIContracts1.Organization.Usage.CodeInterpreterSessions.Get.route", expected: 3) {
                Benchmark.consume(OpenAIContracts1.Organization.Usage.CodeInterpreterSessions.Get.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("OpenAIContracts1.Organization.Usage.Completions.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Usage.Completions.Get.route) }
            Self.record("OpenAIContracts1.Organization.Usage.Embeddings.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Usage.Embeddings.Get.route) }
            Self.record("OpenAIContracts1.Organization.Usage.FileSearchCalls.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Usage.FileSearchCalls.Get.route) }
            Self.record("OpenAIContracts1.Organization.Usage.Images.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Usage.Images.Get.route) }
            Self.record("OpenAIContracts1.Organization.Usage.Moderations.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Usage.Moderations.Get.route) }
            Self.record("OpenAIContracts1.Organization.Usage.VectorStores.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Usage.VectorStores.Get.route) }
            Self.record("OpenAIContracts1.Organization.Usage.WebSearchCalls.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Usage.WebSearchCalls.Get.route) }
            Self.record("OpenAIContracts1.Organization.Usage.Decisions.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Usage.Decisions.Get.route) }
            Self.record("OpenAIContracts1.Organization.Users.Roles.List.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Users.Roles.List.route) }
            Self.record("OpenAIContracts1.Organization.Users.Roles.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Users.Roles.Create.route) }
            Self.record("OpenAIContracts1.Organization.Users.Roles.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Users.Roles.Get.route) }
            Self.record("OpenAIContracts1.Organization.Users.Roles.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.Users.Roles.Delete.route) }
            Self.record("OpenAIContracts1.Organization.Users.List.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Users.List.route) }
            Self.record("OpenAIContracts1.Organization.Users.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Users.Get.route) }
            Self.record("OpenAIContracts1.Organization.Users.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Users.Update.route) }
            Self.record("OpenAIContracts1.Organization.Users.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.Users.Delete.route) }
            Self.record("OpenAIContracts1.Organization.ExternalKeys.List.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.ExternalKeys.List.route) }
            Self.record("OpenAIContracts1.Organization.ExternalKeys.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.ExternalKeys.Create.route) }
            Self.record("OpenAIContracts1.Organization.ExternalKeys.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.ExternalKeys.Get.route) }
            Self.record("OpenAIContracts1.Organization.ExternalKeys.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts1.Organization.ExternalKeys.Delete.route) }
            Self.record("OpenAIContracts1.Organization.ExternalKeys.Validate.route", expected: 3) { Benchmark.consume(OpenAIContracts1.Organization.ExternalKeys.Validate.route) }
        }
    }
#endif
