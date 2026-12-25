public import JSON

extension OpenAI.Path {
    public struct FineTuning: Sendable {
        let contract: OpenAI.API
        public var alpha: OpenAI.Path.FineTuning.Alpha { .init(contract: contract) }
        public var checkpoints: OpenAI.Path.FineTuning.Checkpoints { .init(contract: contract) }
        public var jobs: OpenAI.Path.FineTuning.Jobs { .init(contract: contract) }
        public func fineTunedModelCheckpoint(_ fineTunedModelCheckpoint: String) -> OpenAI.Path.FineTuning.FineTunedModelCheckpoint {
            .init(contract: contract, fineTunedModelCheckpoint: fineTunedModelCheckpoint)
        }
        public func fineTuningJob(_ fineTuningJobId: String) -> OpenAI.Path.FineTuning.FineTuningJob { .init(contract: contract, fineTuningJobId: fineTuningJobId) }

        public struct Alpha: Sendable {
            let contract: OpenAI.API
            public var graders: OpenAI.Path.FineTuning.Alpha.Graders { .init(contract: contract) }

            public struct Graders: Sendable {
                let contract: OpenAI.API
                public var run: OpenAI.Path.FineTuning.Alpha.Graders.Run { .init(contract: contract) }
                public var validate: OpenAI.Path.FineTuning.Alpha.Graders.Validate { .init(contract: contract) }

                public struct Run: Sendable {
                    let contract: OpenAI.API
                    public func create(
                        grader: OpenAI.API.FineTuning.Alpha.Graders.Run.Request.Create.Grader,
                        modelSample: String,
                        item: JSON? = nil
                    ) async throws(OpenAI.Failure) -> OpenAI.RunGraderResponse {
                        try await self.contract.fineTuning.alpha.graders.run.create(OpenAI.API.FineTuning.Alpha.Graders.Run.Request.Create(grader: grader, modelSample: modelSample, item: item))
                    }
                }

                public struct Validate: Sendable {
                    let contract: OpenAI.API
                    public func create(grader: OpenAI.API.FineTuning.Alpha.Graders.Validate.Request.Create.Grader) async throws(OpenAI.Failure) -> OpenAI.ValidateGraderResponse {
                        try await self.contract.fineTuning.alpha.graders.validate.create(OpenAI.API.FineTuning.Alpha.Graders.Validate.Request.Create(grader: grader))
                    }
                }
            }
        }

        public struct Checkpoints: Sendable {
            let contract: OpenAI.API
        }

        public struct Jobs: Sendable {
            let contract: OpenAI.API
            public func list(after: String? = nil, limit: Int64? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.ListPaginatedFineTuningJobsResponse {
                try await self.contract.fineTuning.jobs.list(OpenAI.API.FineTuning.Jobs.Request.ListQuery(after: after, limit: limit, metadata: metadata))
            }
            public func create(
                model: OpenAI.API.FineTuning.Jobs.Request.Create.Model,
                trainingFile: String,
                hyperparameters: OpenAI.API.FineTuning.Jobs.Request.Create.Hyperparameters? = nil,
                suffix: String? = nil,
                validationFile: String? = nil,
                integrations: [OpenAI.API.FineTuning.Jobs.Request.Create.Integrations]? = nil,
                seed: Int64? = nil,
                method: OpenAI.FineTuneMethod? = nil,
                metadata: [String: String]? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.FineTuningJob {
                try await self.contract.fineTuning.jobs.create(
                    OpenAI.API.FineTuning.Jobs.Request.Create(
                        model: model,
                        trainingFile: trainingFile,
                        hyperparameters: hyperparameters,
                        suffix: suffix,
                        validationFile: validationFile,
                        integrations: integrations,
                        seed: seed,
                        method: method,
                        metadata: metadata
                    )
                )
            }
        }

        public struct FineTunedModelCheckpoint: Sendable {
            let contract: OpenAI.API
            let fineTunedModelCheckpoint: String
            public var permissions: OpenAI.Path.FineTuning.FineTunedModelCheckpoint.Permissions { .init(contract: contract, fineTunedModelCheckpoint: fineTunedModelCheckpoint) }
            public func permission(_ permissionId: String) -> OpenAI.Path.FineTuning.FineTunedModelCheckpoint.Permission {
                .init(contract: contract, fineTunedModelCheckpoint: fineTunedModelCheckpoint, permissionId: permissionId)
            }

            public struct Permissions: Sendable {
                let contract: OpenAI.API
                let fineTunedModelCheckpoint: String
                public func list(
                    projectId: String? = nil,
                    after: String? = nil,
                    limit: Int64? = nil,
                    order: OpenAI.API.FineTuning.Checkpoints.Permissions.Request.ListQuery.Order? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.ListFineTuningCheckpointPermissionResponse {
                    try await self.contract.fineTuning.checkpoints.permissions.list(
                        fineTunedModelCheckpoint: self.fineTunedModelCheckpoint,
                        OpenAI.API.FineTuning.Checkpoints.Permissions.Request.ListQuery(projectId: projectId, after: after, limit: limit, order: order)
                    )
                }
                public func create(projectIds: [String]) async throws(OpenAI.Failure) -> OpenAI.ListFineTuningCheckpointPermissionResponse {
                    try await self.contract.fineTuning.checkpoints.permissions.create(
                        fineTunedModelCheckpoint: self.fineTunedModelCheckpoint,
                        OpenAI.API.FineTuning.Checkpoints.Permissions.Request.Create(projectIds: projectIds)
                    )
                }
            }

            public struct Permission: Sendable {
                let contract: OpenAI.API
                let fineTunedModelCheckpoint: String
                let permissionId: String
                public func delete() async throws(OpenAI.Failure) -> OpenAI.DeleteFineTuningCheckpointPermissionResponse {
                    try await self.contract.fineTuning.checkpoints.permissions.delete(fineTunedModelCheckpoint: self.fineTunedModelCheckpoint, permissionId: self.permissionId)
                }
            }
        }

        public struct FineTuningJob: Sendable {
            let contract: OpenAI.API
            let fineTuningJobId: String
            public var checkpoints: OpenAI.Path.FineTuning.FineTuningJob.Checkpoints { .init(contract: contract, fineTuningJobId: fineTuningJobId) }
            public var events: OpenAI.Path.FineTuning.FineTuningJob.Events { .init(contract: contract, fineTuningJobId: fineTuningJobId) }
            public func get() async throws(OpenAI.Failure) -> OpenAI.FineTuningJob { try await self.contract.fineTuning.jobs.get(fineTuningJobId: self.fineTuningJobId) }
            public func cancel() async throws(OpenAI.Failure) -> OpenAI.FineTuningJob { try await self.contract.fineTuning.jobs.cancel(fineTuningJobId: self.fineTuningJobId) }
            public func pause() async throws(OpenAI.Failure) -> OpenAI.FineTuningJob { try await self.contract.fineTuning.jobs.pause(fineTuningJobId: self.fineTuningJobId) }
            public func resume() async throws(OpenAI.Failure) -> OpenAI.FineTuningJob { try await self.contract.fineTuning.jobs.resume(fineTuningJobId: self.fineTuningJobId) }

            public struct Checkpoints: Sendable {
                let contract: OpenAI.API
                let fineTuningJobId: String
                public func list(after: String? = nil, limit: Int64? = nil) async throws(OpenAI.Failure) -> OpenAI.ListFineTuningJobCheckpointsResponse {
                    try await self.contract.fineTuning.jobs.checkpoints.list(
                        fineTuningJobId: self.fineTuningJobId,
                        OpenAI.API.FineTuning.Jobs.Checkpoints.Request.ListQuery(after: after, limit: limit)
                    )
                }
            }

            public struct Events: Sendable {
                let contract: OpenAI.API
                let fineTuningJobId: String
                public func list(after: String? = nil, limit: Int64? = nil) async throws(OpenAI.Failure) -> OpenAI.ListFineTuningJobEventsResponse {
                    try await self.contract.fineTuning.jobs.events.list(fineTuningJobId: self.fineTuningJobId, OpenAI.API.FineTuning.Jobs.Events.Request.ListQuery(after: after, limit: limit))
                }
            }
        }
    }
}
