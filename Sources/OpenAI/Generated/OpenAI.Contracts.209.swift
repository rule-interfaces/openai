extension OpenAI.Path {
    public struct Eval: Sendable {
        let contract: OpenAI.API
        let evalId: String
        public var runs: OpenAI.Path.Eval.Runs { .init(contract: contract, evalId: evalId) }
        public func run(_ runId: String) -> OpenAI.Path.Eval.Run { .init(contract: contract, evalId: evalId, runId: runId) }
        public func get() async throws(OpenAI.Failure) -> OpenAI.Eval { try await self.contract.evals.get(evalId: self.evalId) }
        public func update(name: String? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.Eval {
            try await self.contract.evals.update(evalId: self.evalId, OpenAI.API.Evals.Request.Update(name: name, metadata: metadata))
        }
        public func delete() async throws(OpenAI.Failure) -> OpenAI.API.Evals.Reply.Delete { try await self.contract.evals.delete(evalId: self.evalId) }

        public struct Runs: Sendable {
            let contract: OpenAI.API
            let evalId: String
            public func list(
                after: String? = nil,
                limit: Int64? = nil,
                order: OpenAI.API.Evals.Runs.Request.ListQuery.Order? = nil,
                status: OpenAI.API.Evals.Runs.Request.ListQuery.Status? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.EvalRunList {
                try await self.contract.evals.runs.list(evalId: self.evalId, OpenAI.API.Evals.Runs.Request.ListQuery(after: after, limit: limit, order: order, status: status))
            }
            public func create(dataSource: OpenAI.API.Evals.Runs.Request.Create.DataSource, name: String? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.EvalRun {
                try await self.contract.evals.runs.create(evalId: self.evalId, OpenAI.API.Evals.Runs.Request.Create(dataSource: dataSource, name: name, metadata: metadata))
            }
        }

        public struct Run: Sendable {
            let contract: OpenAI.API
            let evalId: String
            let runId: String
            public var outputItems: OpenAI.Path.Eval.Run.OutputItems { .init(contract: contract, evalId: evalId, runId: runId) }
            public func outputItem(_ outputItemId: String) -> OpenAI.Path.Eval.Run.OutputItem { .init(contract: contract, evalId: evalId, runId: runId, outputItemId: outputItemId) }
            public func get() async throws(OpenAI.Failure) -> OpenAI.EvalRun { try await self.contract.evals.runs.get(evalId: self.evalId, runId: self.runId) }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.API.Evals.Runs.Reply.Delete { try await self.contract.evals.runs.delete(evalId: self.evalId, runId: self.runId) }
            public func cancel() async throws(OpenAI.Failure) -> OpenAI.EvalRun { try await self.contract.evals.runs.cancel(evalId: self.evalId, runId: self.runId) }

            public struct OutputItems: Sendable {
                let contract: OpenAI.API
                let evalId: String
                let runId: String
                public func list(
                    after: String? = nil,
                    limit: Int64? = nil,
                    status: OpenAI.API.Evals.Runs.OutputItems.Request.ListQuery.Status? = nil,
                    order: OpenAI.API.Evals.Runs.OutputItems.Request.ListQuery.Order? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.EvalRunOutputItemList {
                    try await self.contract.evals.runs.outputItems.list(
                        evalId: self.evalId,
                        runId: self.runId,
                        OpenAI.API.Evals.Runs.OutputItems.Request.ListQuery(after: after, limit: limit, status: status, order: order)
                    )
                }
            }

            public struct OutputItem: Sendable {
                let contract: OpenAI.API
                let evalId: String
                let runId: String
                let outputItemId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.EvalRunOutputItem {
                    try await self.contract.evals.runs.outputItems.get(evalId: self.evalId, runId: self.runId, outputItemId: self.outputItemId)
                }
            }
        }
    }
}
