#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import OpenAI_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OpenAIContracts4.Safety.CasesValue.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Safety.CasesValue.Get.route) }
            Self.record("OpenAIContracts4.Safety.Alerts.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Safety.Alerts.Get.route) }
            Self.record("OpenAIContracts4.ContentProvenanceChecks.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.ContentProvenanceChecks.Create.route) }
            Self.record("OpenAIContracts4.Videos.Characters.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Videos.Characters.Create.route) }
            Self.record("OpenAIContracts4.Videos.Characters.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Videos.Characters.Get.route) }
            Self.record("OpenAIContracts4.Videos.Edits.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Videos.Edits.Create.route) }
            Self.record("OpenAIContracts4.Videos.Extensions.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Videos.Extensions.Create.route) }
            Self.record("OpenAIContracts4.Videos.Content.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Videos.Content.Get.route) }
            Self.record("OpenAIContracts4.Videos.List.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Videos.List.route) }
            Self.record("OpenAIContracts4.Videos.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Videos.Create.route) }
            Self.record("OpenAIContracts4.Videos.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Videos.Get.route) }
            Self.record("OpenAIContracts4.Videos.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Videos.Delete.route) }
            Self.record("OpenAIContracts4.Videos.Remix.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Videos.Remix.route) }
            Self.record("OpenAIContracts4.Skills.Content.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Skills.Content.Get.route) }
            Self.record("OpenAIContracts4.Skills.Versions.Content.Get.route", expected: 4) { Benchmark.consume(OpenAIContracts4.Skills.Versions.Content.Get.route) }
            Self.record("OpenAIContracts4.Skills.Versions.List.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Skills.Versions.List.route) }
            Self.record("OpenAIContracts4.Skills.Versions.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Skills.Versions.Create.route) }
            Self.record("OpenAIContracts4.Skills.Versions.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Skills.Versions.Get.route) }
            Self.record("OpenAIContracts4.Skills.Versions.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Skills.Versions.Delete.route) }
            Self.record("OpenAIContracts4.Skills.List.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Skills.List.route) }
            Self.record("OpenAIContracts4.Skills.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Skills.Create.route) }
            Self.record("OpenAIContracts4.Skills.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Skills.Get.route) }
            Self.record("OpenAIContracts4.Skills.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Skills.Update.route) }
            Self.record("OpenAIContracts4.Skills.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Skills.Delete.route) }
            Self.record("OpenAIContracts4.Chatkit.Sessions.Cancel.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Chatkit.Sessions.Cancel.route) }
            Self.record("OpenAIContracts4.Chatkit.Sessions.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Chatkit.Sessions.Create.route) }
            Self.record("OpenAIContracts4.Chatkit.Threads.Items.List.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Chatkit.Threads.Items.List.route) }
            Self.record("OpenAIContracts4.Chatkit.Threads.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Chatkit.Threads.Get.route) }
            Self.record("OpenAIContracts4.Chatkit.Threads.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Chatkit.Threads.Delete.route) }
            Self.record("OpenAIContracts4.Chatkit.Threads.List.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Chatkit.Threads.List.route) }
            Self.record("OpenAIContracts4.Decisions.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Decisions.Create.route) }
            Self.record("OpenAIContracts4.Agents.Automations.Invocations.List.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Automations.Invocations.List.route) }
            Self.record("OpenAIContracts4.Agents.Automations.Invocations.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Automations.Invocations.Create.route) }
            Self.record("OpenAIContracts4.Agents.Automations.Invocations.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Automations.Invocations.Get.route) }
            Self.record("OpenAIContracts4.Agents.Automations.List.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Automations.List.route) }
            Self.record("OpenAIContracts4.Agents.Automations.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Automations.Create.route) }
            Self.record("OpenAIContracts4.Agents.Automations.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Automations.Get.route) }
            Self.record("OpenAIContracts4.Agents.Automations.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Automations.Update.route) }
            Self.record("OpenAIContracts4.Agents.Automations.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Automations.Delete.route) }
            Self.record("OpenAIContracts4.Agents.Automations.Pause.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Automations.Pause.route) }
            Self.record("OpenAIContracts4.Agents.Automations.Resume.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Automations.Resume.route) }
            Self.record("OpenAIContracts4.Agents.Environments.Files.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Environments.Files.Get.route) }
            Self.record("OpenAIContracts4.Agents.Environments.Files.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Environments.Files.Update.route) }
            Self.record("OpenAIContracts4.Agents.Environments.Templates.List.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Environments.Templates.List.route) }
            Self.record("OpenAIContracts4.Agents.Environments.Templates.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Environments.Templates.Create.route) }
            Self.record("OpenAIContracts4.Agents.Environments.Templates.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Environments.Templates.Get.route) }
            Self.record("OpenAIContracts4.Agents.Environments.Templates.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Environments.Templates.Update.route) }
            Self.record("OpenAIContracts4.Agents.Environments.Templates.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Environments.Templates.Delete.route) }
            Self.record("OpenAIContracts4.Agents.Environments.List.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Environments.List.route) }
            Self.record("OpenAIContracts4.Agents.Environments.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Environments.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("OpenAIContracts4.Agents.Environments.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Environments.Get.route) }
            Self.record("OpenAIContracts4.Agents.HistoryStores.Sessions.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.HistoryStores.Sessions.Get.route) }
            Self.record("OpenAIContracts4.Agents.HistoryStores.GetQuery.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.HistoryStores.GetQuery.route) }
            Self.record("OpenAIContracts4.Agents.HistoryStores.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.HistoryStores.Create.route) }
            Self.record("OpenAIContracts4.Agents.HistoryStores.GetStoreId.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.HistoryStores.GetStoreId.route) }
            Self.record("OpenAIContracts4.Agents.HistoryStores.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.HistoryStores.Update.route) }
            Self.record("OpenAIContracts4.Agents.HistoryStores.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.HistoryStores.Delete.route) }
            Self.record("OpenAIContracts4.Agents.MemoryStores.Notes.List.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.MemoryStores.Notes.List.route) }
            Self.record("OpenAIContracts4.Agents.MemoryStores.Notes.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.MemoryStores.Notes.Create.route) }
            Self.record("OpenAIContracts4.Agents.MemoryStores.Notes.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.MemoryStores.Notes.Get.route) }
            Self.record("OpenAIContracts4.Agents.MemoryStores.Notes.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.MemoryStores.Notes.Update.route) }
            Self.record("OpenAIContracts4.Agents.MemoryStores.Notes.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.MemoryStores.Notes.Delete.route) }
            Self.record("OpenAIContracts4.Agents.MemoryStores.GetQuery.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.MemoryStores.GetQuery.route) }
            Self.record("OpenAIContracts4.Agents.MemoryStores.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.MemoryStores.Create.route) }
            Self.record("OpenAIContracts4.Agents.MemoryStores.GetStoreId.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.MemoryStores.GetStoreId.route) }
            Self.record("OpenAIContracts4.Agents.MemoryStores.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.MemoryStores.Update.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Subagents.Items.List.route", expected: 4) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Subagents.Items.List.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items.List.route", expected: 5) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items.List.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Subagents.Turns.List.route", expected: 4) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Subagents.Turns.List.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Subagents.Turns.Get.route", expected: 4) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Subagents.Turns.Get.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Subagents.List.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Subagents.List.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Subagents.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Subagents.Get.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Artifacts.Content.Get.route", expected: 4) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Artifacts.Content.Get.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Artifacts.List.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Artifacts.List.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Artifacts.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Artifacts.Get.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Artifacts.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Artifacts.Delete.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Events.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Events.Get.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Events.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Events.Update.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Items.List.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Items.List.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations.List.route", expected: 4) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations.List.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations.Get.route", expected: 4) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations.Get.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Traces.List.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Traces.List.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Turns.Items.List.route", expected: 4) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Turns.Items.List.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Turns.List.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Turns.List.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Turns.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Turns.Get.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.List.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.List.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Create.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.CreateStream.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.CreateStream.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Get.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Update.route) }
            Self.record("OpenAIContracts4.Agents.Sessions.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Sessions.Delete.route) }
            Self.record("OpenAIContracts4.Agents.List.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.List.route) }
            Self.record("OpenAIContracts4.Agents.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Create.route) }
            Self.record("OpenAIContracts4.Agents.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Get.route) }
            Self.record("OpenAIContracts4.Agents.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Update.route) }
            Self.record("OpenAIContracts4.Agents.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Agents.Delete.route) }
            Self.record("OpenAIContracts4.Vaults.Credentials.List.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Vaults.Credentials.List.route) }
            Self.record("OpenAIContracts4.Vaults.Credentials.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Vaults.Credentials.Create.route) }
            Self.record("OpenAIContracts4.Vaults.Credentials.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Vaults.Credentials.Get.route) }
            Self.record("OpenAIContracts4.Vaults.Credentials.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Vaults.Credentials.Update.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("OpenAIContracts4.Vaults.Credentials.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts4.Vaults.Credentials.Delete.route) }
            Self.record("OpenAIContracts4.Vaults.List.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Vaults.List.route) }
            Self.record("OpenAIContracts4.Vaults.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Vaults.Create.route) }
            Self.record("OpenAIContracts4.Vaults.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Vaults.Get.route) }
            Self.record("OpenAIContracts4.Vaults.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Vaults.Update.route) }
            Self.record("OpenAIContracts4.Vaults.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts4.Vaults.Delete.route) }
            Self.record("OpenAIContracts4.WebhookEndpoints.List.route", expected: 2) { Benchmark.consume(OpenAIContracts4.WebhookEndpoints.List.route) }
            Self.record("OpenAIContracts4.WebhookEndpoints.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts4.WebhookEndpoints.Create.route) }
            Self.record("OpenAIContracts4.WebhookEndpoints.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts4.WebhookEndpoints.Get.route) }
            Self.record("OpenAIContracts4.WebhookEndpoints.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts4.WebhookEndpoints.Update.route) }
            Self.record("OpenAIContracts4.WebhookEndpoints.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts4.WebhookEndpoints.Delete.route) }
            Self.record("OpenAIContracts4.WebhookEndpoints.RotateSecret.route", expected: 3) { Benchmark.consume(OpenAIContracts4.WebhookEndpoints.RotateSecret.route) }
            Self.record("OpenAIContracts4.WebhookEndpoints.Test.route", expected: 3) { Benchmark.consume(OpenAIContracts4.WebhookEndpoints.Test.route) }
            Self.record("OpenAIContracts4.WebhookEventTypes.List.route", expected: 2) { Benchmark.consume(OpenAIContracts4.WebhookEventTypes.List.route) }
        }
    }
#endif
