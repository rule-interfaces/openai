public import Byte

extension OpenAI.Path {
    public struct Agents: Sendable {
        let contract: OpenAI.API
        public var automations: OpenAI.Path.Agents.Automations { .init(contract: contract) }
        public var environments: OpenAI.Path.Agents.Environments { .init(contract: contract) }
        public var historyStores: OpenAI.Path.Agents.HistoryStores { .init(contract: contract) }
        public var memoryStores: OpenAI.Path.Agents.MemoryStores { .init(contract: contract) }
        public var sessions: OpenAI.Path.Agents.Sessions { .init(contract: contract) }
        public func automation(_ automationId: String) -> OpenAI.Path.Agents.Automation { .init(contract: contract, automationId: automationId) }
        public func environment(_ environmentId: String) -> OpenAI.Path.Agents.Environment { .init(contract: contract, environmentId: environmentId) }
        public func session(_ sessionId: String) -> OpenAI.Path.Agents.Session { .init(contract: contract, sessionId: sessionId) }
        public func list(limit: Int64? = nil, order: OpenAI.API.Agents.Request.ListQuery.Order? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.AgentListResource {
            try await self.contract.agents.list(OpenAI.API.Agents.Request.ListQuery(limit: limit, order: order, after: after))
        }
        public func create(
            model: String,
            defaultEnvironment: OpenAI.AgentEnvironmentParam? = nil,
            experimental: OpenAI.ExperimentalConfigParam? = nil,
            metadata: [String: String]? = nil,
            name: String? = nil,
            reasoning: OpenAI.ReasoningParam? = nil,
            text: OpenAI.TextParam? = nil,
            serviceTier: OpenAI.API.Agents.Request.Create.ServiceTier? = nil,
            instructions: String? = nil,
            tools: [OpenAI.PersistedAgentToolConfigParam]? = nil,
            multiAgent: OpenAI.MultiAgentConfigCurrentParam? = nil,
            compaction: OpenAI.CompactionParam? = nil
        ) async throws(OpenAI.Failure) -> OpenAI.AgentResource {
            try await self.contract.agents.create(
                OpenAI.API.Agents.Request.Create(
                    model: model,
                    defaultEnvironment: defaultEnvironment,
                    experimental: experimental,
                    metadata: metadata,
                    name: name,
                    reasoning: reasoning,
                    text: text,
                    serviceTier: serviceTier,
                    instructions: instructions,
                    tools: tools,
                    multiAgent: multiAgent,
                    compaction: compaction
                )
            )
        }

        public struct Automations: Sendable {
            let contract: OpenAI.API
            public func list(
                limit: Int64? = nil,
                order: OpenAI.API.Agents.Automations.Request.ListQuery.Order? = nil,
                after: String? = nil,
                sessionId: String? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.API.Agents.Automations.Reply.List {
                try await self.contract.agents.automations.list(OpenAI.API.Agents.Automations.Request.ListQuery(limit: limit, order: order, after: after, sessionId: sessionId))
            }
            public func create(_ request: OpenAI.CreateAutomationParams) async throws(OpenAI.Failure) -> OpenAI.AutomationResource { try await self.contract.agents.automations.create(request) }
        }

        public struct Environments: Sendable {
            let contract: OpenAI.API
            public var templates: OpenAI.Path.Agents.Environments.Templates { .init(contract: contract) }
            public func environmentTemplate(_ environmentTemplateId: String) -> OpenAI.Path.Agents.Environments.EnvironmentTemplate {
                .init(contract: contract, environmentTemplateId: environmentTemplateId)
            }
            public func list(
                limit: Int64? = nil,
                order: OpenAI.API.Agents.Environments.Request.ListQuery.Order? = nil,
                after: String? = nil,
                type: String? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.AgentEnvironmentListResource {
                try await self.contract.agents.environments.list(OpenAI.API.Agents.Environments.Request.ListQuery(limit: limit, order: order, after: after, type: type))
            }
            public func create(
                _ headers: OpenAI.API.Agents.Environments.Request.CreateHeaders,
                _ request: OpenAI.API.Agents.Environments.Request.Create
            ) async throws(OpenAI.Failure) -> OpenAI.PublicEnvironmentResource { try await self.contract.agents.environments.create(headers, request) }

            public struct Templates: Sendable {
                let contract: OpenAI.API
                public func list(
                    limit: Int64? = nil,
                    order: OpenAI.API.Agents.Environments.Templates.Request.ListQuery.Order? = nil,
                    after: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.EnvironmentTemplateListResource {
                    try await self.contract.agents.environments.templates.list(OpenAI.API.Agents.Environments.Templates.Request.ListQuery(limit: limit, order: order, after: after))
                }
                public func create(
                    packages: OpenAI.EnvironmentPackagesParam? = nil,
                    setupCommands: [OpenAI.SetupCommandParam]? = nil,
                    network: OpenAI.NetworkPolicyParam? = nil,
                    desktop: OpenAI.DesktopParam? = nil,
                    env: [String: String]? = nil,
                    capabilityDirectories: [String]? = nil,
                    skills: [OpenAI.HostedSkillParam]? = nil,
                    plugins: [OpenAI.HostedPluginParamInline]? = nil,
                    files: [OpenAI.HostedEnvironmentFileParam]? = nil,
                    name: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.EnvironmentTemplateResource {
                    try await self.contract.agents.environments.templates.create(
                        OpenAI.API.Agents.Environments.Templates.Request.Create(
                            packages: packages,
                            setupCommands: setupCommands,
                            network: network,
                            desktop: desktop,
                            env: env,
                            capabilityDirectories: capabilityDirectories,
                            skills: skills,
                            plugins: plugins,
                            files: files,
                            name: name
                        )
                    )
                }
            }

            public struct EnvironmentTemplate: Sendable {
                let contract: OpenAI.API
                let environmentTemplateId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.EnvironmentTemplateResource {
                    try await self.contract.agents.environments.templates.get(environmentTemplateId: self.environmentTemplateId)
                }
                public func update(
                    name: String? = nil,
                    packages: OpenAI.EnvironmentPackagesParam? = nil,
                    setupCommands: [OpenAI.SetupCommandParam]? = nil,
                    network: OpenAI.NetworkPolicyParam? = nil,
                    desktop: OpenAI.DesktopParam? = nil,
                    env: [String: String]? = nil,
                    capabilityDirectories: [String]? = nil,
                    skills: [OpenAI.HostedSkillParam]? = nil,
                    plugins: [OpenAI.HostedPluginParamInline]? = nil,
                    files: [OpenAI.HostedEnvironmentFileParam]? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.EnvironmentTemplateResource {
                    try await self.contract.agents.environments.templates.update(
                        environmentTemplateId: self.environmentTemplateId,
                        OpenAI.API.Agents.Environments.Templates.Request.Update(
                            name: name,
                            packages: packages,
                            setupCommands: setupCommands,
                            network: network,
                            desktop: desktop,
                            env: env,
                            capabilityDirectories: capabilityDirectories,
                            skills: skills,
                            plugins: plugins,
                            files: files
                        )
                    )
                }
                public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedEnvironmentTemplateResource {
                    try await self.contract.agents.environments.templates.delete(environmentTemplateId: self.environmentTemplateId)
                }
            }
        }

        public struct HistoryStores: Sendable {
            let contract: OpenAI.API
            public func callAsFunction(_ storeId: String) -> OpenAI.Path.Agents.HistoryStores.Item { .init(contract: contract, storeId: storeId) }
            public func get(limit: Int64? = nil, page: String? = nil) async throws(OpenAI.Failure) -> OpenAI.HistoryStoreList {
                try await self.contract.agents.historyStores.get(OpenAI.API.Agents.HistoryStores.Request.GetQueryQuery(limit: limit, page: page))
            }
            public func create(name: String? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.HistoryStoreResource {
                try await self.contract.agents.historyStores.create(OpenAI.API.Agents.HistoryStores.Request.Create(name: name, metadata: metadata))
            }

            public struct Item: Sendable {
                let contract: OpenAI.API
                let storeId: String
                public var sessions: OpenAI.Path.Agents.HistoryStores.Item.Sessions { .init(contract: contract, storeId: storeId) }
                public func get() async throws(OpenAI.Failure) -> OpenAI.HistoryStoreResource { try await self.contract.agents.historyStores.get(storeId: self.storeId) }
                public func update(name: String? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.HistoryStoreResource {
                    try await self.contract.agents.historyStores.update(storeId: self.storeId, OpenAI.API.Agents.HistoryStores.Request.Update(name: name, metadata: metadata))
                }
                public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedHistoryStoreResource { try await self.contract.agents.historyStores.delete(storeId: self.storeId) }

                public struct Sessions: Sendable {
                    let contract: OpenAI.API
                    let storeId: String
                    public func get(limit: Int64? = nil, page: String? = nil) async throws(OpenAI.Failure) -> OpenAI.HistoryStoreSessionList {
                        try await self.contract.agents.historyStores.sessions.get(storeId: self.storeId, OpenAI.API.Agents.HistoryStores.Sessions.Request.GetQuery(limit: limit, page: page))
                    }
                }
            }
        }

        public struct MemoryStores: Sendable {
            let contract: OpenAI.API
            public func callAsFunction(_ storeId: String) -> OpenAI.Path.Agents.MemoryStores.Item { .init(contract: contract, storeId: storeId) }
            public func get(limit: Int64? = nil, page: String? = nil) async throws(OpenAI.Failure) -> OpenAI.MemoryStoreList {
                try await self.contract.agents.memoryStores.get(OpenAI.API.Agents.MemoryStores.Request.GetQueryQuery(limit: limit, page: page))
            }
            public func create(name: String? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.MemoryStoreResource {
                try await self.contract.agents.memoryStores.create(OpenAI.API.Agents.MemoryStores.Request.Create(name: name, metadata: metadata))
            }

            public struct Item: Sendable {
                let contract: OpenAI.API
                let storeId: String
                public var notes: OpenAI.Path.Agents.MemoryStores.Item.Notes { .init(contract: contract, storeId: storeId) }
                public func note(_ noteId: String) -> OpenAI.Path.Agents.MemoryStores.Item.Note { .init(contract: contract, storeId: storeId, noteId: noteId) }
                public func get() async throws(OpenAI.Failure) -> OpenAI.MemoryStoreResource { try await self.contract.agents.memoryStores.get(storeId: self.storeId) }
                public func update(name: String? = nil, metadata: [String: String]? = nil) async throws(OpenAI.Failure) -> OpenAI.MemoryStoreResource {
                    try await self.contract.agents.memoryStores.update(storeId: self.storeId, OpenAI.API.Agents.MemoryStores.Request.Update(name: name, metadata: metadata))
                }

                public struct Notes: Sendable {
                    let contract: OpenAI.API
                    let storeId: String
                    public func list(limit: Int64? = nil, after: String? = nil) async throws(OpenAI.Failure) -> OpenAI.MemoryNoteList {
                        try await self.contract.agents.memoryStores.notes.list(storeId: self.storeId, OpenAI.API.Agents.MemoryStores.Notes.Request.ListQuery(limit: limit, after: after))
                    }
                    public func create(path: String, content: String) async throws(OpenAI.Failure) -> OpenAI.MemoryNoteResource {
                        try await self.contract.agents.memoryStores.notes.create(storeId: self.storeId, OpenAI.API.Agents.MemoryStores.Notes.Request.Create(path: path, content: content))
                    }
                }

                public struct Note: Sendable {
                    let contract: OpenAI.API
                    let storeId: String
                    let noteId: String
                    public func get() async throws(OpenAI.Failure) -> OpenAI.MemoryNoteResource { try await self.contract.agents.memoryStores.notes.get(storeId: self.storeId, noteId: self.noteId) }
                    public func update(content: String, expectedRevision: Int64) async throws(OpenAI.Failure) -> OpenAI.MemoryNoteResource {
                        try await self.contract.agents.memoryStores.notes.update(
                            storeId: self.storeId,
                            noteId: self.noteId,
                            OpenAI.API.Agents.MemoryStores.Notes.Request.Update(content: content, expectedRevision: expectedRevision)
                        )
                    }
                    public func delete(expectedRevision: Int64) async throws(OpenAI.Failure) -> OpenAI.DeletedMemoryResource {
                        try await self.contract.agents.memoryStores.notes.delete(
                            storeId: self.storeId,
                            noteId: self.noteId,
                            OpenAI.API.Agents.MemoryStores.Notes.Request.DeleteQuery(expectedRevision: expectedRevision)
                        )
                    }
                }
            }
        }

        public struct Sessions: Sendable {
            let contract: OpenAI.API
            public func list(
                limit: Int64? = nil,
                order: OpenAI.API.Agents.Sessions.Request.ListQuery.Order? = nil,
                after: String? = nil,
                agentId: String? = nil,
                metadata: [String: String]? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.SessionListResource {
                try await self.contract.agents.sessions.list(OpenAI.API.Agents.Sessions.Request.ListQuery(limit: limit, order: order, after: after, agentId: agentId, metadata: metadata))
            }
            public func create(
                environment: OpenAI.EnvironmentParam? = nil,
                events: [OpenAI.SessionInputParam]? = nil,
                expiresAfter: OpenAI.SessionExpirationParam? = nil,
                review: OpenAI.API.Agents.Sessions.Request.Create.Review? = nil,
                spendControl: OpenAI.SessionBudgetControlParams? = nil,
                metadata: [String: String]? = nil,
                agent: OpenAI.BetaSessionAgentParam? = nil,
                agentId: String? = nil,
                vaultIds: [String]? = nil,
                input: OpenAI.CreateSessionInputParam? = nil,
                accessPrograms: OpenAI.AccessProgramsParam2? = nil,
                promptCacheOptions: OpenAI.PromptCacheOptionsParam2? = nil,
                stream: Bool? = nil,
                streamOptions: OpenAI.SessionStreamOptionsParam? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.SessionResource {
                try await self.contract.agents.sessions.create(
                    OpenAI.API.Agents.Sessions.Request.Create(
                        environment: environment,
                        events: events,
                        expiresAfter: expiresAfter,
                        review: review,
                        spendControl: spendControl,
                        metadata: metadata,
                        agent: agent,
                        agentId: agentId,
                        vaultIds: vaultIds,
                        input: input,
                        accessPrograms: accessPrograms,
                        promptCacheOptions: promptCacheOptions,
                        stream: stream,
                        streamOptions: streamOptions
                    )
                )
            }
        }

        public struct Automation: Sendable {
            let contract: OpenAI.API
            let automationId: String
            public var invocations: OpenAI.Path.Agents.Automation.Invocations { .init(contract: contract, automationId: automationId) }
            public func invocation(_ invocationId: String) -> OpenAI.Path.Agents.Automation.Invocation { .init(contract: contract, automationId: automationId, invocationId: invocationId) }
            public func get() async throws(OpenAI.Failure) -> OpenAI.AutomationResource { try await self.contract.agents.automations.get(automationId: self.automationId) }
            public func update(
                name: String? = nil,
                target: OpenAI.AutomationTargetParam? = nil,
                metadata: [String: String]? = nil,
                expression: String? = nil,
                timezone: String? = nil,
                runAt: Int64? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.AutomationResource {
                try await self.contract.agents.automations.update(
                    automationId: self.automationId,
                    OpenAI.API.Agents.Automations.Request.Update(name: name, target: target, metadata: metadata, expression: expression, timezone: timezone, runAt: runAt)
                )
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedAutomationResource { try await self.contract.agents.automations.delete(automationId: self.automationId) }
            public func pause() async throws(OpenAI.Failure) -> OpenAI.AutomationResource { try await self.contract.agents.automations.pause(automationId: self.automationId) }
            public func resume() async throws(OpenAI.Failure) -> OpenAI.AutomationResource { try await self.contract.agents.automations.resume(automationId: self.automationId) }

            public struct Invocations: Sendable {
                let contract: OpenAI.API
                let automationId: String
                public func list(
                    limit: Int64? = nil,
                    order: OpenAI.API.Agents.Automations.Invocations.Request.ListQuery.Order? = nil,
                    after: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.API.Agents.Automations.Invocations.Reply.List {
                    try await self.contract.agents.automations.invocations.list(
                        automationId: self.automationId,
                        OpenAI.API.Agents.Automations.Invocations.Request.ListQuery(limit: limit, order: order, after: after)
                    )
                }
                public func create() async throws(OpenAI.Failure) -> OpenAI.AutomationInvocationResource {
                    try await self.contract.agents.automations.invocations.create(automationId: self.automationId)
                }
            }

            public struct Invocation: Sendable {
                let contract: OpenAI.API
                let automationId: String
                let invocationId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.AutomationInvocationResource {
                    try await self.contract.agents.automations.invocations.get(automationId: self.automationId, invocationId: self.invocationId)
                }
            }
        }

        public struct Environment: Sendable {
            let contract: OpenAI.API
            let environmentId: String
            public var files: OpenAI.Path.Agents.Environment.Files { .init(contract: contract, environmentId: environmentId) }
            public func get() async throws(OpenAI.Failure) -> OpenAI.PublicEnvironmentResource { try await self.contract.agents.environments.get(environmentId: self.environmentId) }

            public struct Files: Sendable {
                let contract: OpenAI.API
                let environmentId: String
                public func get(
                    path: String? = nil,
                    limit: Int64? = nil,
                    order: OpenAI.API.Agents.Environments.Files.Request.GetQuery.Order? = nil,
                    page: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.EnvironmentFileListResource {
                    try await self.contract.agents.environments.files.get(
                        environmentId: self.environmentId,
                        OpenAI.API.Agents.Environments.Files.Request.GetQuery(path: path, limit: limit, order: order, page: page)
                    )
                }
                public func update(_ request: OpenAI.HostedEnvironmentFileParam) async throws(OpenAI.Failure) -> OpenAI.EnvironmentFileResource {
                    try await self.contract.agents.environments.files.update(environmentId: self.environmentId, request)
                }
            }
        }

        public struct Session: Sendable {
            let contract: OpenAI.API
            let sessionId: String
            public var subagents: OpenAI.Path.Agents.Session.Subagents { .init(contract: contract, sessionId: sessionId) }
            public var artifacts: OpenAI.Path.Agents.Session.Artifacts { .init(contract: contract, sessionId: sessionId) }
            public var events: OpenAI.Path.Agents.Session.Events { .init(contract: contract, sessionId: sessionId) }
            public var items: OpenAI.Path.Agents.Session.Items { .init(contract: contract, sessionId: sessionId) }
            public var outcomes: OpenAI.Path.Agents.Session.Outcomes { .init(contract: contract, sessionId: sessionId) }
            public var traces: OpenAI.Path.Agents.Session.Traces { .init(contract: contract, sessionId: sessionId) }
            public var turns: OpenAI.Path.Agents.Session.Turns { .init(contract: contract, sessionId: sessionId) }
            public func subagent(_ subagentId: String) -> OpenAI.Path.Agents.Session.Subagent { .init(contract: contract, sessionId: sessionId, subagentId: subagentId) }
            public func artifact(_ artifactId: String) -> OpenAI.Path.Agents.Session.Artifact { .init(contract: contract, sessionId: sessionId, artifactId: artifactId) }
            public func outcome(_ outcomeId: String) -> OpenAI.Path.Agents.Session.Outcome { .init(contract: contract, sessionId: sessionId, outcomeId: outcomeId) }
            public func turn(_ turnId: String) -> OpenAI.Path.Agents.Session.Turn { .init(contract: contract, sessionId: sessionId, turnId: turnId) }
            public func get() async throws(OpenAI.Failure) -> OpenAI.SessionResource { try await self.contract.agents.sessions.get(sessionId: self.sessionId) }
            public func update(
                expiresAfter: OpenAI.SessionExpirationParam? = nil,
                accessPrograms: OpenAI.AccessProgramsUpdateParam? = nil,
                promptCacheOptions: OpenAI.PromptCacheOptionsParam2? = nil,
                vaultIds: [String]? = nil,
                review: OpenAI.API.Agents.Sessions.Request.Update.Review? = nil,
                spendControl: OpenAI.SessionBudgetControlParams? = nil,
                agent: OpenAI.UpdateSessionAgentParam? = nil,
                metadata: [String: String]? = nil
            ) async throws(OpenAI.Failure) -> OpenAI.SessionResource {
                try await self.contract.agents.sessions.update(
                    sessionId: self.sessionId,
                    OpenAI.API.Agents.Sessions.Request.Update(
                        expiresAfter: expiresAfter,
                        accessPrograms: accessPrograms,
                        promptCacheOptions: promptCacheOptions,
                        vaultIds: vaultIds,
                        review: review,
                        spendControl: spendControl,
                        agent: agent,
                        metadata: metadata
                    )
                )
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedSessionResource { try await self.contract.agents.sessions.delete(sessionId: self.sessionId) }

            public struct Subagents: Sendable {
                let contract: OpenAI.API
                let sessionId: String
                public func list(
                    limit: Int64? = nil,
                    order: OpenAI.API.Agents.Sessions.Subagents.Request.ListQuery.Order? = nil,
                    after: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.API.Agents.Sessions.Subagents.Reply.List {
                    try await self.contract.agents.sessions.subagents.list(sessionId: self.sessionId, OpenAI.API.Agents.Sessions.Subagents.Request.ListQuery(limit: limit, order: order, after: after))
                }
            }

            public struct Artifacts: Sendable {
                let contract: OpenAI.API
                let sessionId: String
                public func list(
                    limit: Int64? = nil,
                    order: OpenAI.API.Agents.Sessions.Artifacts.Request.ListQuery.Order? = nil,
                    after: String? = nil,
                    environmentId: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.SessionArtifactListResource {
                    try await self.contract.agents.sessions.artifacts.list(
                        sessionId: self.sessionId,
                        OpenAI.API.Agents.Sessions.Artifacts.Request.ListQuery(limit: limit, order: order, after: after, environmentId: environmentId)
                    )
                }
            }

            public struct Events: Sendable {
                let contract: OpenAI.API
                let sessionId: String
                public func get(includeObfuscation: Bool? = nil) async throws(OpenAI.Failure) -> String {
                    try await self.contract.agents.sessions.events.get(sessionId: self.sessionId, OpenAI.API.Agents.Sessions.Events.Request.GetQuery(includeObfuscation: includeObfuscation))
                }
                public func update(_ headers: OpenAI.API.Agents.Sessions.Events.Request.UpdateHeaders, _ request: OpenAI.API.Agents.Sessions.Events.Request.Update) async throws(OpenAI.Failure) {
                    try await self.contract.agents.sessions.events.update(sessionId: self.sessionId, headers, request)
                }
            }

            public struct Items: Sendable {
                let contract: OpenAI.API
                let sessionId: String
                public func list(
                    limit: Int64? = nil,
                    order: OpenAI.API.Agents.Sessions.Items.Request.ListQuery.Order? = nil,
                    after: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.SessionItemListResource {
                    try await self.contract.agents.sessions.items.list(sessionId: self.sessionId, OpenAI.API.Agents.Sessions.Items.Request.ListQuery(limit: limit, order: order, after: after))
                }
            }

            public struct Outcomes: Sendable {
                let contract: OpenAI.API
                let sessionId: String
            }

            public struct Traces: Sendable {
                let contract: OpenAI.API
                let sessionId: String
                public func list(
                    limit: Int64? = nil,
                    order: OpenAI.API.Agents.Sessions.Traces.Request.ListQuery.Order? = nil,
                    after: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.SessionTraceListResource {
                    try await self.contract.agents.sessions.traces.list(sessionId: self.sessionId, OpenAI.API.Agents.Sessions.Traces.Request.ListQuery(limit: limit, order: order, after: after))
                }
            }

            public struct Turns: Sendable {
                let contract: OpenAI.API
                let sessionId: String
                public func list(
                    limit: Int64? = nil,
                    order: OpenAI.API.Agents.Sessions.Turns.Request.ListQuery.Order? = nil,
                    after: String? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.SessionTurnListResource {
                    try await self.contract.agents.sessions.turns.list(sessionId: self.sessionId, OpenAI.API.Agents.Sessions.Turns.Request.ListQuery(limit: limit, order: order, after: after))
                }
            }

            public struct Subagent: Sendable {
                let contract: OpenAI.API
                let sessionId: String
                let subagentId: String
                public var items: OpenAI.Path.Agents.Session.Subagent.Items { .init(contract: contract, sessionId: sessionId, subagentId: subagentId) }
                public var turns: OpenAI.Path.Agents.Session.Subagent.Turns { .init(contract: contract, sessionId: sessionId, subagentId: subagentId) }
                public func turn(_ turnId: String) -> OpenAI.Path.Agents.Session.Subagent.Turn { .init(contract: contract, sessionId: sessionId, subagentId: subagentId, turnId: turnId) }
                public func get() async throws(OpenAI.Failure) -> OpenAI.SubagentResource {
                    try await self.contract.agents.sessions.subagents.get(sessionId: self.sessionId, subagentId: self.subagentId)
                }

                public struct Items: Sendable {
                    let contract: OpenAI.API
                    let sessionId: String
                    let subagentId: String
                    public func list(
                        limit: Int64? = nil,
                        order: OpenAI.API.Agents.Sessions.Subagents.Items.Request.ListQuery.Order? = nil,
                        after: String? = nil
                    ) async throws(OpenAI.Failure) -> OpenAI.SessionItemListResource {
                        try await self.contract.agents.sessions.subagents.items.list(
                            sessionId: self.sessionId,
                            subagentId: self.subagentId,
                            OpenAI.API.Agents.Sessions.Subagents.Items.Request.ListQuery(limit: limit, order: order, after: after)
                        )
                    }
                }

                public struct Turns: Sendable {
                    let contract: OpenAI.API
                    let sessionId: String
                    let subagentId: String
                    public func list(
                        limit: Int64? = nil,
                        order: OpenAI.API.Agents.Sessions.Subagents.Turns.Request.ListQuery.Order? = nil,
                        after: String? = nil
                    ) async throws(OpenAI.Failure) -> OpenAI.SessionTurnListResource {
                        try await self.contract.agents.sessions.subagents.turns.list(
                            sessionId: self.sessionId,
                            subagentId: self.subagentId,
                            OpenAI.API.Agents.Sessions.Subagents.Turns.Request.ListQuery(limit: limit, order: order, after: after)
                        )
                    }
                }

                public struct Turn: Sendable {
                    let contract: OpenAI.API
                    let sessionId: String
                    let subagentId: String
                    let turnId: String
                    public var items: OpenAI.Path.Agents.Session.Subagent.Turn.Items { .init(contract: contract, sessionId: sessionId, subagentId: subagentId, turnId: turnId) }
                    public func get() async throws(OpenAI.Failure) -> OpenAI.TurnResource {
                        try await self.contract.agents.sessions.subagents.turns.get(sessionId: self.sessionId, subagentId: self.subagentId, turnId: self.turnId)
                    }

                    public struct Items: Sendable {
                        let contract: OpenAI.API
                        let sessionId: String
                        let subagentId: String
                        let turnId: String
                        public func list(
                            limit: Int64? = nil,
                            order: OpenAI.API.Agents.Sessions.Subagents.Turns.Items.Request.ListQuery.Order? = nil,
                            after: String? = nil
                        ) async throws(OpenAI.Failure) -> OpenAI.SessionItemListResource {
                            try await self.contract.agents.sessions.subagents.turns.items.list(
                                sessionId: self.sessionId,
                                subagentId: self.subagentId,
                                turnId: self.turnId,
                                OpenAI.API.Agents.Sessions.Subagents.Turns.Items.Request.ListQuery(limit: limit, order: order, after: after)
                            )
                        }
                    }
                }
            }

            public struct Artifact: Sendable {
                let contract: OpenAI.API
                let sessionId: String
                let artifactId: String
                public var content: OpenAI.Path.Agents.Session.Artifact.Content { .init(contract: contract, sessionId: sessionId, artifactId: artifactId) }
                public func get() async throws(OpenAI.Failure) -> OpenAI.SessionArtifactResource {
                    try await self.contract.agents.sessions.artifacts.get(sessionId: self.sessionId, artifactId: self.artifactId)
                }
                public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedSessionArtifactResource {
                    try await self.contract.agents.sessions.artifacts.delete(sessionId: self.sessionId, artifactId: self.artifactId)
                }

                public struct Content: Sendable {
                    let contract: OpenAI.API
                    let sessionId: String
                    let artifactId: String
                    public func get() async throws(OpenAI.Failure) -> [Byte] { try await self.contract.agents.sessions.artifacts.content.get(sessionId: self.sessionId, artifactId: self.artifactId) }
                }
            }

            public struct Outcome: Sendable {
                let contract: OpenAI.API
                let sessionId: String
                let outcomeId: String
                public var evaluations: OpenAI.Path.Agents.Session.Outcome.Evaluations { .init(contract: contract, sessionId: sessionId, outcomeId: outcomeId) }
                public func evaluation(_ evaluationId: String) -> OpenAI.Path.Agents.Session.Outcome.Evaluation {
                    .init(contract: contract, sessionId: sessionId, outcomeId: outcomeId, evaluationId: evaluationId)
                }

                public struct Evaluations: Sendable {
                    let contract: OpenAI.API
                    let sessionId: String
                    let outcomeId: String
                    public func list(
                        limit: Int64? = nil,
                        order: OpenAI.API.Agents.Sessions.Outcomes.Evaluations.Request.ListQuery.Order? = nil,
                        after: String? = nil
                    ) async throws(OpenAI.Failure) -> OpenAI.OutcomeEvaluationListResource {
                        try await self.contract.agents.sessions.outcomes.evaluations.list(
                            sessionId: self.sessionId,
                            outcomeId: self.outcomeId,
                            OpenAI.API.Agents.Sessions.Outcomes.Evaluations.Request.ListQuery(limit: limit, order: order, after: after)
                        )
                    }
                }

                public struct Evaluation: Sendable {
                    let contract: OpenAI.API
                    let sessionId: String
                    let outcomeId: String
                    let evaluationId: String
                    public func get() async throws(OpenAI.Failure) -> OpenAI.OutcomeEvaluationResource {
                        try await self.contract.agents.sessions.outcomes.evaluations.get(sessionId: self.sessionId, outcomeId: self.outcomeId, evaluationId: self.evaluationId)
                    }
                }
            }

            public struct Turn: Sendable {
                let contract: OpenAI.API
                let sessionId: String
                let turnId: String
                public var items: OpenAI.Path.Agents.Session.Turn.Items { .init(contract: contract, sessionId: sessionId, turnId: turnId) }
                public func get() async throws(OpenAI.Failure) -> OpenAI.TurnResource { try await self.contract.agents.sessions.turns.get(sessionId: self.sessionId, turnId: self.turnId) }

                public struct Items: Sendable {
                    let contract: OpenAI.API
                    let sessionId: String
                    let turnId: String
                    public func list(
                        limit: Int64? = nil,
                        order: OpenAI.API.Agents.Sessions.Turns.Items.Request.ListQuery.Order? = nil,
                        after: String? = nil
                    ) async throws(OpenAI.Failure) -> OpenAI.SessionItemListResource {
                        try await self.contract.agents.sessions.turns.items.list(
                            sessionId: self.sessionId,
                            turnId: self.turnId,
                            OpenAI.API.Agents.Sessions.Turns.Items.Request.ListQuery(limit: limit, order: order, after: after)
                        )
                    }
                }
            }
        }
    }
}
