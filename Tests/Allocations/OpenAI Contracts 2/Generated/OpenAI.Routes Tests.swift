#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import OpenAI_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OpenAIContracts2.Responses.Compact.CreateBeta.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Responses.Compact.CreateBeta.route) }
            Self.record("OpenAIContracts2.Responses.Compact.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Responses.Compact.Create.route) }
            Self.record("OpenAIContracts2.Responses.InputItems.ListBeta.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Responses.InputItems.ListBeta.route) }
            Self.record("OpenAIContracts2.Responses.InputItems.List.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Responses.InputItems.List.route) }
            Self.record("OpenAIContracts2.Responses.InputTokens.CreateBeta.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Responses.InputTokens.CreateBeta.route) }
            Self.record("OpenAIContracts2.Responses.InputTokens.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Responses.InputTokens.Create.route) }
            Self.record("OpenAIContracts2.Responses.CreateBeta.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Responses.CreateBeta.route) }
            Self.record("OpenAIContracts2.Responses.CreateBetaStream.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Responses.CreateBetaStream.route) }
            Self.record("OpenAIContracts2.Responses.GetBeta.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Responses.GetBeta.route) }
            Self.record("OpenAIContracts2.Responses.GetBetaStream.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Responses.GetBetaStream.route) }
            Self.record("OpenAIContracts2.Responses.DeleteBeta.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Responses.DeleteBeta.route) }
            Self.record("OpenAIContracts2.Responses.CancelBeta.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Responses.CancelBeta.route) }
            Self.record("OpenAIContracts2.Responses.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Responses.Create.route) }
            Self.record("OpenAIContracts2.Responses.CreateStream.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Responses.CreateStream.route) }
            Self.record("OpenAIContracts2.Responses.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Responses.Get.route) }
            Self.record("OpenAIContracts2.Responses.GetStream.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Responses.GetStream.route) }
            Self.record("OpenAIContracts2.Responses.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Responses.Delete.route) }
            Self.record("OpenAIContracts2.Responses.Cancel.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Responses.Cancel.route) }
            Self.record("OpenAIContracts2.Assistants.GetQuery.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Assistants.GetQuery.route) }
            Self.record("OpenAIContracts2.Assistants.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Assistants.Create.route) }
            Self.record("OpenAIContracts2.Assistants.GetAssistantId.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Assistants.GetAssistantId.route) }
            Self.record("OpenAIContracts2.Assistants.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Assistants.Update.route) }
            Self.record("OpenAIContracts2.Assistants.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Assistants.Delete.route) }
            Self.record("OpenAIContracts2.Audio.Speech.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Audio.Speech.Create.route) }
            Self.record("OpenAIContracts2.Audio.Speech.CreateStream.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Audio.Speech.CreateStream.route) }
            Self.record("OpenAIContracts2.Audio.Transcriptions.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Audio.Transcriptions.Create.route) }
            Self.record("OpenAIContracts2.Audio.Transcriptions.CreateStream.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Audio.Transcriptions.CreateStream.route) }
            Self.record("OpenAIContracts2.Audio.Translations.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Audio.Translations.Create.route) }
            Self.record("OpenAIContracts2.Audio.VoiceConsents.List.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Audio.VoiceConsents.List.route) }
            Self.record("OpenAIContracts2.Audio.VoiceConsents.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Audio.VoiceConsents.Create.route) }
            Self.record("OpenAIContracts2.Audio.VoiceConsents.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Audio.VoiceConsents.Get.route) }
            Self.record("OpenAIContracts2.Audio.VoiceConsents.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Audio.VoiceConsents.Update.route) }
            Self.record("OpenAIContracts2.Audio.VoiceConsents.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Audio.VoiceConsents.Delete.route) }
            Self.record("OpenAIContracts2.Audio.Voices.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Audio.Voices.Create.route) }
            Self.record("OpenAIContracts2.Audio.Voices.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Audio.Voices.Delete.route) }
            Self.record("OpenAIContracts2.Batches.List.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Batches.List.route) }
            Self.record("OpenAIContracts2.Batches.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Batches.Create.route) }
            Self.record("OpenAIContracts2.Batches.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Batches.Get.route) }
            Self.record("OpenAIContracts2.Batches.Cancel.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Batches.Cancel.route) }
            Self.record("OpenAIContracts2.Chat.Completions.Messages.List.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Chat.Completions.Messages.List.route) }
            Self.record("OpenAIContracts2.Chat.Completions.List.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Chat.Completions.List.route) }
            Self.record("OpenAIContracts2.Chat.Completions.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Chat.Completions.Create.route) }
            Self.record("OpenAIContracts2.Chat.Completions.CreateStream.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Chat.Completions.CreateStream.route) }
            Self.record("OpenAIContracts2.Chat.Completions.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Chat.Completions.Get.route) }
            Self.record("OpenAIContracts2.Chat.Completions.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Chat.Completions.Update.route) }
            Self.record("OpenAIContracts2.Chat.Completions.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Chat.Completions.Delete.route) }
            Self.record("OpenAIContracts2.Completions.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Completions.Create.route) }
            Self.record("OpenAIContracts2.Completions.CreateStream.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Completions.CreateStream.route) }
            Self.record("OpenAIContracts2.Containers.Files.Content.Get.route", expected: 4) { Benchmark.consume(OpenAIContracts2.Containers.Files.Content.Get.route) }
            Self.record("OpenAIContracts2.Containers.Files.List.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Containers.Files.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("OpenAIContracts2.Containers.Files.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Containers.Files.Create.route) }
            Self.record("OpenAIContracts2.Containers.Files.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Containers.Files.Get.route) }
            Self.record("OpenAIContracts2.Containers.Files.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Containers.Files.Delete.route) }
            Self.record("OpenAIContracts2.Containers.List.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Containers.List.route) }
            Self.record("OpenAIContracts2.Containers.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Containers.Create.route) }
            Self.record("OpenAIContracts2.Containers.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Containers.Get.route) }
            Self.record("OpenAIContracts2.Containers.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Containers.Delete.route) }
            Self.record("OpenAIContracts2.Conversations.Items.List.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Conversations.Items.List.route) }
            Self.record("OpenAIContracts2.Conversations.Items.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Conversations.Items.Create.route) }
            Self.record("OpenAIContracts2.Conversations.Items.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Conversations.Items.Get.route) }
            Self.record("OpenAIContracts2.Conversations.Items.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Conversations.Items.Delete.route) }
            Self.record("OpenAIContracts2.Conversations.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Conversations.Create.route) }
            Self.record("OpenAIContracts2.Conversations.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Conversations.Get.route) }
            Self.record("OpenAIContracts2.Conversations.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Conversations.Update.route) }
            Self.record("OpenAIContracts2.Conversations.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Conversations.Delete.route) }
            Self.record("OpenAIContracts2.Embeddings.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Embeddings.Create.route) }
            Self.record("OpenAIContracts2.Organization.TextWatermarking.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.TextWatermarking.Get.route) }
            Self.record("OpenAIContracts2.Organization.TextWatermarking.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.TextWatermarking.Update.route) }
            Self.record("OpenAIContracts2.Organization.ServiceTierSettings.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.ServiceTierSettings.Get.route) }
            Self.record("OpenAIContracts2.Organization.ServiceTierSettings.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.ServiceTierSettings.Update.route) }
            Self.record("OpenAIContracts2.Organization.ApiKeySettings.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.ApiKeySettings.Get.route) }
            Self.record("OpenAIContracts2.Organization.ApiKeySettings.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.ApiKeySettings.Update.route) }
            Self.record("OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.List.route", expected: 3) {
                Benchmark.consume(OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.List.route)
            }
            Self.record("OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Create.route", expected: 3) {
                Benchmark.consume(OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Create.route)
            }
            Self.record("OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Get.route", expected: 3) {
                Benchmark.consume(OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Get.route)
            }
            Self.record("OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Update.route", expected: 3) {
                Benchmark.consume(OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Update.route)
            }
            Self.record("OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Delete.route", expected: 3) {
                Benchmark.consume(OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules.Delete.route)
            }
            Self.record("OpenAIContracts2.Organization.WorkloadIdentityProviders.List.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.WorkloadIdentityProviders.List.route) }
            Self.record("OpenAIContracts2.Organization.WorkloadIdentityProviders.Create.route", expected: 2) {
                Benchmark.consume(OpenAIContracts2.Organization.WorkloadIdentityProviders.Create.route)
            }
            Self.record("OpenAIContracts2.Organization.WorkloadIdentityProviders.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.WorkloadIdentityProviders.Get.route) }
            Self.record("OpenAIContracts2.Organization.WorkloadIdentityProviders.Update.route", expected: 2) {
                Benchmark.consume(OpenAIContracts2.Organization.WorkloadIdentityProviders.Update.route)
            }
            Self.record("OpenAIContracts2.Organization.WorkloadIdentityProviders.Delete.route", expected: 2) {
                Benchmark.consume(OpenAIContracts2.Organization.WorkloadIdentityProviders.Delete.route)
            }
            Self.record("OpenAIContracts2.Organization.ExternalStorage.List.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.ExternalStorage.List.route) }
            Self.record("OpenAIContracts2.Organization.ExternalStorage.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.ExternalStorage.Create.route) }
            Self.record("OpenAIContracts2.Organization.ExternalStorage.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.ExternalStorage.Get.route) }
            Self.record("OpenAIContracts2.Organization.ExternalStorage.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.ExternalStorage.Delete.route) }
            Self.record("OpenAIContracts2.Organization.ExternalStorage.Validate.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Organization.ExternalStorage.Validate.route) }
            Self.record("OpenAIContracts2.Organization.SpendLimit.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.SpendLimit.Get.route) }
            Self.record("OpenAIContracts2.Organization.SpendLimit.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.SpendLimit.Update.route) }
            Self.record("OpenAIContracts2.Organization.SpendLimit.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.SpendLimit.Delete.route) }
            Self.record("OpenAIContracts2.Organization.ApiKeyExpiryPolicy.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.ApiKeyExpiryPolicy.Get.route) }
            Self.record("OpenAIContracts2.Organization.Health.Alerts.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.Health.Alerts.Get.route) }
            Self.record("OpenAIContracts2.Organization.Health.AlertRules.GetQuery.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.Health.AlertRules.GetQuery.route) }
            Self.record("OpenAIContracts2.Organization.Health.AlertRules.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.Health.AlertRules.Create.route) }
            Self.record("OpenAIContracts2.Organization.Health.AlertRules.GetAlertRuleId.route", expected: 2) {
                Benchmark.consume(OpenAIContracts2.Organization.Health.AlertRules.GetAlertRuleId.route)
            }
            Self.record("OpenAIContracts2.Organization.Health.AlertRules.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.Health.AlertRules.Update.route) }
            Self.record("OpenAIContracts2.Organization.Health.AlertRules.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.Health.AlertRules.Delete.route) }
            Self.record("OpenAIContracts2.Organization.WebhookEndpoints.List.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.WebhookEndpoints.List.route) }
            Self.record("OpenAIContracts2.Organization.WebhookEndpoints.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.WebhookEndpoints.Create.route) }
            Self.record("OpenAIContracts2.Organization.WebhookEndpoints.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.WebhookEndpoints.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("OpenAIContracts2.Organization.WebhookEndpoints.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.WebhookEndpoints.Update.route) }
            Self.record("OpenAIContracts2.Organization.WebhookEndpoints.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.WebhookEndpoints.Delete.route) }
            Self.record("OpenAIContracts2.Organization.WebhookEndpoints.RotateSecret.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Organization.WebhookEndpoints.RotateSecret.route) }
            Self.record("OpenAIContracts2.Organization.WebhookEndpoints.Test.route", expected: 3) { Benchmark.consume(OpenAIContracts2.Organization.WebhookEndpoints.Test.route) }
            Self.record("OpenAIContracts2.Organization.WebhookEventTypes.List.route", expected: 2) { Benchmark.consume(OpenAIContracts2.Organization.WebhookEventTypes.List.route) }
        }
    }
#endif
