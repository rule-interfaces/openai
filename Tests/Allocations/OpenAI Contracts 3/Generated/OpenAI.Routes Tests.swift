#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import OpenAI_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OpenAIContracts3.Evals.Runs.OutputItems.List.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Evals.Runs.OutputItems.List.route) }
            Self.record("OpenAIContracts3.Evals.Runs.OutputItems.Get.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Evals.Runs.OutputItems.Get.route) }
            Self.record("OpenAIContracts3.Evals.Runs.List.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Evals.Runs.List.route) }
            Self.record("OpenAIContracts3.Evals.Runs.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Evals.Runs.Create.route) }
            Self.record("OpenAIContracts3.Evals.Runs.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Evals.Runs.Get.route) }
            Self.record("OpenAIContracts3.Evals.Runs.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Evals.Runs.Delete.route) }
            Self.record("OpenAIContracts3.Evals.Runs.Cancel.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Evals.Runs.Cancel.route) }
            Self.record("OpenAIContracts3.Evals.List.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Evals.List.route) }
            Self.record("OpenAIContracts3.Evals.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Evals.Create.route) }
            Self.record("OpenAIContracts3.Evals.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Evals.Get.route) }
            Self.record("OpenAIContracts3.Evals.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Evals.Update.route) }
            Self.record("OpenAIContracts3.Evals.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Evals.Delete.route) }
            Self.record("OpenAIContracts3.Files.Content.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Files.Content.Get.route) }
            Self.record("OpenAIContracts3.Files.GetQuery.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Files.GetQuery.route) }
            Self.record("OpenAIContracts3.Files.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Files.Create.route) }
            Self.record("OpenAIContracts3.Files.GetFileId.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Files.GetFileId.route) }
            Self.record("OpenAIContracts3.Files.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Files.Delete.route) }
            Self.record("OpenAIContracts3.FineTuning.Alpha.Graders.Run.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.FineTuning.Alpha.Graders.Run.Create.route) }
            Self.record("OpenAIContracts3.FineTuning.Alpha.Graders.Validate.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.FineTuning.Alpha.Graders.Validate.Create.route) }
            Self.record("OpenAIContracts3.FineTuning.Checkpoints.Permissions.List.route", expected: 3) { Benchmark.consume(OpenAIContracts3.FineTuning.Checkpoints.Permissions.List.route) }
            Self.record("OpenAIContracts3.FineTuning.Checkpoints.Permissions.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts3.FineTuning.Checkpoints.Permissions.Create.route) }
            Self.record("OpenAIContracts3.FineTuning.Checkpoints.Permissions.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts3.FineTuning.Checkpoints.Permissions.Delete.route) }
            Self.record("OpenAIContracts3.FineTuning.Jobs.Checkpoints.List.route", expected: 3) { Benchmark.consume(OpenAIContracts3.FineTuning.Jobs.Checkpoints.List.route) }
            Self.record("OpenAIContracts3.FineTuning.Jobs.Events.List.route", expected: 3) { Benchmark.consume(OpenAIContracts3.FineTuning.Jobs.Events.List.route) }
            Self.record("OpenAIContracts3.FineTuning.Jobs.List.route", expected: 2) { Benchmark.consume(OpenAIContracts3.FineTuning.Jobs.List.route) }
            Self.record("OpenAIContracts3.FineTuning.Jobs.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.FineTuning.Jobs.Create.route) }
            Self.record("OpenAIContracts3.FineTuning.Jobs.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts3.FineTuning.Jobs.Get.route) }
            Self.record("OpenAIContracts3.FineTuning.Jobs.Cancel.route", expected: 3) { Benchmark.consume(OpenAIContracts3.FineTuning.Jobs.Cancel.route) }
            Self.record("OpenAIContracts3.FineTuning.Jobs.Pause.route", expected: 3) { Benchmark.consume(OpenAIContracts3.FineTuning.Jobs.Pause.route) }
            Self.record("OpenAIContracts3.FineTuning.Jobs.Resume.route", expected: 3) { Benchmark.consume(OpenAIContracts3.FineTuning.Jobs.Resume.route) }
            Self.record("OpenAIContracts3.Images.Edits.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Images.Edits.Create.route) }
            Self.record("OpenAIContracts3.Images.Edits.CreateStream.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Images.Edits.CreateStream.route) }
            Self.record("OpenAIContracts3.Images.Generations.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Images.Generations.Create.route) }
            Self.record("OpenAIContracts3.Images.Generations.CreateStream.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Images.Generations.CreateStream.route) }
            Self.record("OpenAIContracts3.Images.Variations.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Images.Variations.Create.route) }
            Self.record("OpenAIContracts3.Live.Sessions.Content.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Live.Sessions.Content.Get.route) }
            Self.record("OpenAIContracts3.Live.Sessions.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Live.Sessions.Create.route) }
            Self.record("OpenAIContracts3.Live.Sessions.Accept.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Live.Sessions.Accept.route) }
            Self.record("OpenAIContracts3.Live.Sessions.Fork.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Live.Sessions.Fork.route) }
            Self.record("OpenAIContracts3.Live.Sessions.Hangup.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Live.Sessions.Hangup.route) }
            Self.record("OpenAIContracts3.Live.Sessions.Refer.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Live.Sessions.Refer.route) }
            Self.record("OpenAIContracts3.Live.Sessions.Reject.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Live.Sessions.Reject.route) }
            Self.record("OpenAIContracts3.Models.List.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Models.List.route) }
            Self.record("OpenAIContracts3.Models.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Models.Get.route) }
            Self.record("OpenAIContracts3.Models.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Models.Delete.route) }
            Self.record("OpenAIContracts3.Moderations.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Moderations.Create.route) }
            Self.record("OpenAIContracts3.Projects.Groups.Roles.List.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Projects.Groups.Roles.List.route) }
            Self.record("OpenAIContracts3.Projects.Groups.Roles.Create.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Projects.Groups.Roles.Create.route) }
            Self.record("OpenAIContracts3.Projects.Groups.Roles.Get.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Projects.Groups.Roles.Get.route) }
            Self.record("OpenAIContracts3.Projects.Groups.Roles.Delete.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Projects.Groups.Roles.Delete.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("OpenAIContracts3.Projects.Roles.List.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Projects.Roles.List.route) }
            Self.record("OpenAIContracts3.Projects.Roles.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Projects.Roles.Create.route) }
            Self.record("OpenAIContracts3.Projects.Roles.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Projects.Roles.Get.route) }
            Self.record("OpenAIContracts3.Projects.Roles.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Projects.Roles.Update.route) }
            Self.record("OpenAIContracts3.Projects.Roles.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Projects.Roles.Delete.route) }
            Self.record("OpenAIContracts3.Projects.Users.Roles.List.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Projects.Users.Roles.List.route) }
            Self.record("OpenAIContracts3.Projects.Users.Roles.Create.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Projects.Users.Roles.Create.route) }
            Self.record("OpenAIContracts3.Projects.Users.Roles.Get.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Projects.Users.Roles.Get.route) }
            Self.record("OpenAIContracts3.Projects.Users.Roles.Delete.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Projects.Users.Roles.Delete.route) }
            Self.record("OpenAIContracts3.Realtime.Calls.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Realtime.Calls.Create.route) }
            Self.record("OpenAIContracts3.Realtime.Calls.Accept.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Realtime.Calls.Accept.route) }
            Self.record("OpenAIContracts3.Realtime.Calls.Hangup.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Realtime.Calls.Hangup.route) }
            Self.record("OpenAIContracts3.Realtime.Calls.Refer.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Realtime.Calls.Refer.route) }
            Self.record("OpenAIContracts3.Realtime.Calls.Reject.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Realtime.Calls.Reject.route) }
            Self.record("OpenAIContracts3.Realtime.ClientSecrets.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Realtime.ClientSecrets.Create.route) }
            Self.record("OpenAIContracts3.Realtime.Sessions.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Realtime.Sessions.Create.route) }
            Self.record("OpenAIContracts3.Realtime.TranscriptionSessions.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Realtime.TranscriptionSessions.Create.route) }
            Self.record("OpenAIContracts3.Realtime.Translations.ClientSecrets.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Realtime.Translations.ClientSecrets.Create.route) }
            Self.record("OpenAIContracts3.Threads.Runs.Steps.GetThreadIdRunIdQuery.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Threads.Runs.Steps.GetThreadIdRunIdQuery.route) }
            Self.record("OpenAIContracts3.Threads.Runs.Steps.GetThreadIdRunIdStepId.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Threads.Runs.Steps.GetThreadIdRunIdStepId.route) }
            Self.record("OpenAIContracts3.Threads.Runs.CreateRequest.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Threads.Runs.CreateRequest.route) }
            Self.record("OpenAIContracts3.Threads.Runs.CreateStreamRequest.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Threads.Runs.CreateStreamRequest.route) }
            Self.record("OpenAIContracts3.Threads.Runs.GetThreadIdQuery.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Threads.Runs.GetThreadIdQuery.route) }
            Self.record("OpenAIContracts3.Threads.Runs.CreateThreadId.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Threads.Runs.CreateThreadId.route) }
            Self.record("OpenAIContracts3.Threads.Runs.CreateStreamThreadId.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Threads.Runs.CreateStreamThreadId.route) }
            Self.record("OpenAIContracts3.Threads.Runs.GetThreadIdRunId.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Threads.Runs.GetThreadIdRunId.route) }
            Self.record("OpenAIContracts3.Threads.Runs.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Threads.Runs.Update.route) }
            Self.record("OpenAIContracts3.Threads.Runs.Cancel.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Threads.Runs.Cancel.route) }
            Self.record("OpenAIContracts3.Threads.Runs.SubmitToolOutputs.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Threads.Runs.SubmitToolOutputs.route) }
            Self.record("OpenAIContracts3.Threads.Runs.SubmitToolOutputsStream.route", expected: 4) { Benchmark.consume(OpenAIContracts3.Threads.Runs.SubmitToolOutputsStream.route) }
            Self.record("OpenAIContracts3.Threads.Messages.GetThreadIdQuery.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Threads.Messages.GetThreadIdQuery.route) }
            Self.record("OpenAIContracts3.Threads.Messages.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Threads.Messages.Create.route) }
            Self.record("OpenAIContracts3.Threads.Messages.GetThreadIdMessageId.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Threads.Messages.GetThreadIdMessageId.route) }
            Self.record("OpenAIContracts3.Threads.Messages.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Threads.Messages.Update.route) }
            Self.record("OpenAIContracts3.Threads.Messages.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Threads.Messages.Delete.route) }
            Self.record("OpenAIContracts3.Threads.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Threads.Create.route) }
            Self.record("OpenAIContracts3.Threads.Get.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Threads.Get.route) }
            Self.record("OpenAIContracts3.Threads.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Threads.Update.route) }
            Self.record("OpenAIContracts3.Threads.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Threads.Delete.route) }
            Self.record("OpenAIContracts3.Uploads.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.Uploads.Create.route) }
            Self.record("OpenAIContracts3.Uploads.Cancel.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Uploads.Cancel.route) }
            Self.record("OpenAIContracts3.Uploads.Complete.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Uploads.Complete.route) }
            Self.record("OpenAIContracts3.Uploads.Parts.route", expected: 3) { Benchmark.consume(OpenAIContracts3.Uploads.Parts.route) }
            Self.record("OpenAIContracts3.VectorStores.FileBatches.Files.Get.route", expected: 4) { Benchmark.consume(OpenAIContracts3.VectorStores.FileBatches.Files.Get.route) }
            Self.record("OpenAIContracts3.VectorStores.FileBatches.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts3.VectorStores.FileBatches.Create.route) }
            Self.record("OpenAIContracts3.VectorStores.FileBatches.Get.route", expected: 3) { Benchmark.consume(OpenAIContracts3.VectorStores.FileBatches.Get.route) }
            Self.record("OpenAIContracts3.VectorStores.FileBatches.Cancel.route", expected: 4) { Benchmark.consume(OpenAIContracts3.VectorStores.FileBatches.Cancel.route) }
            Self.record("OpenAIContracts3.VectorStores.Files.Content.Get.route", expected: 4) { Benchmark.consume(OpenAIContracts3.VectorStores.Files.Content.Get.route) }
            Self.record("OpenAIContracts3.VectorStores.Files.GetVectorStoreIdQuery.route", expected: 3) { Benchmark.consume(OpenAIContracts3.VectorStores.Files.GetVectorStoreIdQuery.route) }
            Self.record("OpenAIContracts3.VectorStores.Files.Create.route", expected: 3) { Benchmark.consume(OpenAIContracts3.VectorStores.Files.Create.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("OpenAIContracts3.VectorStores.Files.GetVectorStoreIdFileId.route", expected: 3) { Benchmark.consume(OpenAIContracts3.VectorStores.Files.GetVectorStoreIdFileId.route) }
            Self.record("OpenAIContracts3.VectorStores.Files.Update.route", expected: 3) { Benchmark.consume(OpenAIContracts3.VectorStores.Files.Update.route) }
            Self.record("OpenAIContracts3.VectorStores.Files.Delete.route", expected: 3) { Benchmark.consume(OpenAIContracts3.VectorStores.Files.Delete.route) }
            Self.record("OpenAIContracts3.VectorStores.GetQuery.route", expected: 2) { Benchmark.consume(OpenAIContracts3.VectorStores.GetQuery.route) }
            Self.record("OpenAIContracts3.VectorStores.Create.route", expected: 2) { Benchmark.consume(OpenAIContracts3.VectorStores.Create.route) }
            Self.record("OpenAIContracts3.VectorStores.GetVectorStoreId.route", expected: 2) { Benchmark.consume(OpenAIContracts3.VectorStores.GetVectorStoreId.route) }
            Self.record("OpenAIContracts3.VectorStores.Update.route", expected: 2) { Benchmark.consume(OpenAIContracts3.VectorStores.Update.route) }
            Self.record("OpenAIContracts3.VectorStores.Delete.route", expected: 2) { Benchmark.consume(OpenAIContracts3.VectorStores.Delete.route) }
            Self.record("OpenAIContracts3.VectorStores.Search.route", expected: 3) { Benchmark.consume(OpenAIContracts3.VectorStores.Search.route) }
        }
    }
#endif
