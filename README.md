# openai-api

OpenAI's API as a typed interface.

Class: composition.

## Install

- `.package(url: "https://github.com/rule-interfaces/openai-api", branch: "main")`
- `.product(name: "OpenAI", package: "openai-api")`
- `.product(name: "OpenAI HTTP Client", package: "openai-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "OpenAI Language Model", package: "openai-api")`, which needs `traits: ["LanguageModel"]` on the `.package` line
- `.product(name: "OpenAI Test Support", package: "openai-api")`

## Products

- `OpenAI` (library)
- `OpenAI HTTP Client` (library)
- `OpenAI Language Model` (library)
- `OpenAI Test Support` (library)

## Traits

- `HTTPClient`
- `LanguageModel`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### OpenAI

- `OpenAI.API` (typealias)
- `OpenAI.ChatCompletionMessageToolCallChunk.Incomplete` (enum)
- `OpenAI.Key` (struct)
- `OpenAI.Key.Error` (enum)
- `OpenAI.Path` (struct)
- `OpenAI.Path.Agent` (struct)
- `OpenAI.Path.Agents` (struct)
- `OpenAI.Path.Agents.Automation` (struct)
- `OpenAI.Path.Agents.Automation.Invocation` (struct)
- `OpenAI.Path.Agents.Automation.Invocations` (struct)
- `OpenAI.Path.Agents.Automations` (struct)
- `OpenAI.Path.Agents.Environment` (struct)
- `OpenAI.Path.Agents.Environment.Files` (struct)
- `OpenAI.Path.Agents.Environments` (struct)
- `OpenAI.Path.Agents.Environments.EnvironmentTemplate` (struct)
- `OpenAI.Path.Agents.Environments.Templates` (struct)
- `OpenAI.Path.Agents.HistoryStores` (struct)
- `OpenAI.Path.Agents.HistoryStores.Item` (struct)
- `OpenAI.Path.Agents.HistoryStores.Item.Sessions` (struct)
- `OpenAI.Path.Agents.MemoryStores` (struct)
- `OpenAI.Path.Agents.MemoryStores.Item` (struct)
- `OpenAI.Path.Agents.MemoryStores.Item.Note` (struct)
- `OpenAI.Path.Agents.MemoryStores.Item.Notes` (struct)
- `OpenAI.Path.Agents.Session` (struct)
- `OpenAI.Path.Agents.Session.Artifact` (struct)
- `OpenAI.Path.Agents.Session.Artifact.Content` (struct)
- `OpenAI.Path.Agents.Session.Artifacts` (struct)
- `OpenAI.Path.Agents.Session.Events` (struct)
- `OpenAI.Path.Agents.Session.Items` (struct)
- `OpenAI.Path.Agents.Session.Outcome` (struct)
- `OpenAI.Path.Agents.Session.Outcome.Evaluation` (struct)
- `OpenAI.Path.Agents.Session.Outcome.Evaluations` (struct)
- `OpenAI.Path.Agents.Session.Outcomes` (struct)
- `OpenAI.Path.Agents.Session.Subagent` (struct)
- `OpenAI.Path.Agents.Session.Subagent.Items` (struct)
- `OpenAI.Path.Agents.Session.Subagent.Turn` (struct)
- `OpenAI.Path.Agents.Session.Subagent.Turn.Items` (struct)
- `OpenAI.Path.Agents.Session.Subagent.Turns` (struct)
- `OpenAI.Path.Agents.Session.Subagents` (struct)
- `OpenAI.Path.Agents.Session.Traces` (struct)
- `OpenAI.Path.Agents.Session.Turn` (struct)
- `OpenAI.Path.Agents.Session.Turn.Items` (struct)
- `OpenAI.Path.Agents.Session.Turns` (struct)
- `OpenAI.Path.Agents.Sessions` (struct)
- `OpenAI.Path.Assistant` (struct)
- `OpenAI.Path.Assistants` (struct)
- `OpenAI.Path.Audio` (struct)
- `OpenAI.Path.Audio.Consent` (struct)
- `OpenAI.Path.Audio.Speech` (struct)
- `OpenAI.Path.Audio.Transcriptions` (struct)
- `OpenAI.Path.Audio.Translations` (struct)
- `OpenAI.Path.Audio.Voice` (struct)
- `OpenAI.Path.Audio.VoiceConsents` (struct)
- `OpenAI.Path.Audio.Voices` (struct)
- `OpenAI.Path.Batch` (struct)
- `OpenAI.Path.Batches` (struct)
- `OpenAI.Path.Chat` (struct)
- `OpenAI.Path.Chat.Completion` (struct)
- `OpenAI.Path.Chat.Completion.Messages` (struct)
- `OpenAI.Path.Chat.Completions` (struct)
- `OpenAI.Path.Chatkit` (struct)
- `OpenAI.Path.Chatkit.Session` (struct)
- `OpenAI.Path.Chatkit.Sessions` (struct)
- `OpenAI.Path.Chatkit.Thread` (struct)
- `OpenAI.Path.Chatkit.Thread.Items` (struct)
- `OpenAI.Path.Chatkit.Threads` (struct)
- `OpenAI.Path.Completions` (struct)
- `OpenAI.Path.Container` (struct)
- `OpenAI.Path.Container.File` (struct)
- `OpenAI.Path.Container.File.Content` (struct)
- `OpenAI.Path.Container.Files` (struct)
- `OpenAI.Path.Containers` (struct)
- `OpenAI.Path.ContentProvenanceChecks` (struct)
- `OpenAI.Path.Conversation` (struct)
- `OpenAI.Path.Conversation.Item` (struct)
- `OpenAI.Path.Conversation.Items` (struct)
- `OpenAI.Path.Conversations` (struct)
- `OpenAI.Path.Decisions` (struct)
- `OpenAI.Path.Embeddings` (struct)
- `OpenAI.Path.Eval` (struct)
- `OpenAI.Path.Eval.Run` (struct)
- `OpenAI.Path.Eval.Run.OutputItem` (struct)
- `OpenAI.Path.Eval.Run.OutputItems` (struct)
- `OpenAI.Path.Eval.Runs` (struct)
- `OpenAI.Path.Evals` (struct)
- `OpenAI.Path.File` (struct)
- `OpenAI.Path.File.Content` (struct)
- `OpenAI.Path.Files` (struct)
- `OpenAI.Path.FineTuning` (struct)
- `OpenAI.Path.FineTuning.Alpha` (struct)
- `OpenAI.Path.FineTuning.Alpha.Graders` (struct)
- `OpenAI.Path.FineTuning.Alpha.Graders.Run` (struct)
- `OpenAI.Path.FineTuning.Alpha.Graders.Validate` (struct)
- `OpenAI.Path.FineTuning.Checkpoints` (struct)
- `OpenAI.Path.FineTuning.FineTunedModelCheckpoint` (struct)
- `OpenAI.Path.FineTuning.FineTunedModelCheckpoint.Permission` (struct)
- `OpenAI.Path.FineTuning.FineTunedModelCheckpoint.Permissions` (struct)
- `OpenAI.Path.FineTuning.FineTuningJob` (struct)
- `OpenAI.Path.FineTuning.FineTuningJob.Checkpoints` (struct)
- `OpenAI.Path.FineTuning.FineTuningJob.Events` (struct)
- `OpenAI.Path.FineTuning.Jobs` (struct)
- `OpenAI.Path.Images` (struct)
- `OpenAI.Path.Images.Edits` (struct)
- `OpenAI.Path.Images.Generations` (struct)
- `OpenAI.Path.Images.Variations` (struct)
- `OpenAI.Path.Live` (struct)
- `OpenAI.Path.Live.Session` (struct)
- `OpenAI.Path.Live.Session.Content` (struct)
- `OpenAI.Path.Live.Sessions` (struct)
- `OpenAI.Path.Model` (struct)
- `OpenAI.Path.Models` (struct)
- `OpenAI.Path.Moderations` (struct)
- `OpenAI.Path.Organization` (struct)
- `OpenAI.Path.Organization.AdminApiKeys` (struct)
- `OpenAI.Path.Organization.Alert` (struct)
- `OpenAI.Path.Organization.ApiKeyExpiryPolicy` (struct)
- `OpenAI.Path.Organization.ApiKeySettings` (struct)
- `OpenAI.Path.Organization.AuditLogs` (struct)
- `OpenAI.Path.Organization.Certificate` (struct)
- `OpenAI.Path.Organization.Certificates` (struct)
- `OpenAI.Path.Organization.Certificates.Activate` (struct)
- `OpenAI.Path.Organization.Certificates.Deactivate` (struct)
- `OpenAI.Path.Organization.Costs` (struct)
- `OpenAI.Path.Organization.DataRetention` (struct)
- `OpenAI.Path.Organization.ExternalKey` (struct)
- `OpenAI.Path.Organization.ExternalKeys` (struct)
- `OpenAI.Path.Organization.ExternalStorage` (struct)
- `OpenAI.Path.Organization.ExternalStorageStep` (struct)
- `OpenAI.Path.Organization.Group` (struct)
- `OpenAI.Path.Organization.Group.Role` (struct)
- `OpenAI.Path.Organization.Group.Roles` (struct)
- `OpenAI.Path.Organization.Group.User` (struct)
- `OpenAI.Path.Organization.Group.Users` (struct)
- `OpenAI.Path.Organization.Groups` (struct)
- `OpenAI.Path.Organization.Health` (struct)
- `OpenAI.Path.Organization.Health.Alert` (struct)
- `OpenAI.Path.Organization.Health.AlertRule` (struct)
- `OpenAI.Path.Organization.Health.AlertRules` (struct)
- `OpenAI.Path.Organization.Health.Alerts` (struct)
- `OpenAI.Path.Organization.Invite` (struct)
- `OpenAI.Path.Organization.Invites` (struct)
- `OpenAI.Path.Organization.Key` (struct)
- `OpenAI.Path.Organization.Project` (struct)
- `OpenAI.Path.Organization.Project.Alert` (struct)
- `OpenAI.Path.Organization.Project.ApiKey` (struct)
- `OpenAI.Path.Organization.Project.ApiKeyExpiryPolicy` (struct)
- `OpenAI.Path.Organization.Project.ApiKeys` (struct)
- `OpenAI.Path.Organization.Project.Certificates` (struct)
- `OpenAI.Path.Organization.Project.Certificates.Activate` (struct)
- `OpenAI.Path.Organization.Project.Certificates.Deactivate` (struct)
- `OpenAI.Path.Organization.Project.DataRetention` (struct)
- `OpenAI.Path.Organization.Project.Group` (struct)
- `OpenAI.Path.Organization.Project.Groups` (struct)
- `OpenAI.Path.Organization.Project.Health` (struct)
- `OpenAI.Path.Organization.Project.Health.Alert` (struct)
- `OpenAI.Path.Organization.Project.Health.AlertRule` (struct)
- `OpenAI.Path.Organization.Project.Health.AlertRules` (struct)
- `OpenAI.Path.Organization.Project.Health.Alerts` (struct)
- `OpenAI.Path.Organization.Project.HostedToolPermissions` (struct)
- `OpenAI.Path.Organization.Project.ModelPermissions` (struct)
- `OpenAI.Path.Organization.Project.RateLimit` (struct)
- `OpenAI.Path.Organization.Project.RateLimits` (struct)
- `OpenAI.Path.Organization.Project.ServiceAccount` (struct)
- `OpenAI.Path.Organization.Project.ServiceAccounts` (struct)
- `OpenAI.Path.Organization.Project.ServiceTierSettings` (struct)
- `OpenAI.Path.Organization.Project.SpendAlerts` (struct)
- `OpenAI.Path.Organization.Project.SpendLimit` (struct)
- `OpenAI.Path.Organization.Project.TextWatermarking` (struct)
- `OpenAI.Path.Organization.Project.User` (struct)
- `OpenAI.Path.Organization.Project.Users` (struct)
- `OpenAI.Path.Organization.Projects` (struct)
- `OpenAI.Path.Organization.Role` (struct)
- `OpenAI.Path.Organization.Roles` (struct)
- `OpenAI.Path.Organization.ServiceTierSettings` (struct)
- `OpenAI.Path.Organization.SpendAlerts` (struct)
- `OpenAI.Path.Organization.SpendLimit` (struct)
- `OpenAI.Path.Organization.TextWatermarking` (struct)
- `OpenAI.Path.Organization.Usage` (struct)
- `OpenAI.Path.Organization.Usage.AudioSpeeches` (struct)
- `OpenAI.Path.Organization.Usage.AudioTranscriptions` (struct)
- `OpenAI.Path.Organization.Usage.CodeInterpreterSessions` (struct)
- `OpenAI.Path.Organization.Usage.Completions` (struct)
- `OpenAI.Path.Organization.Usage.Decisions` (struct)
- `OpenAI.Path.Organization.Usage.Embeddings` (struct)
- `OpenAI.Path.Organization.Usage.FileSearchCalls` (struct)
- `OpenAI.Path.Organization.Usage.Images` (struct)
- `OpenAI.Path.Organization.Usage.Moderations` (struct)
- `OpenAI.Path.Organization.Usage.VectorStores` (struct)
- `OpenAI.Path.Organization.Usage.WebSearchCalls` (struct)
- `OpenAI.Path.Organization.User` (struct)
- `OpenAI.Path.Organization.User.Role` (struct)
- `OpenAI.Path.Organization.User.Roles` (struct)
- `OpenAI.Path.Organization.Users` (struct)
- `OpenAI.Path.Organization.WebhookEndpoint` (struct)
- `OpenAI.Path.Organization.WebhookEndpoints` (struct)
- `OpenAI.Path.Organization.WebhookEventTypes` (struct)
- `OpenAI.Path.Organization.WorkloadIdentityProvider` (struct)
- `OpenAI.Path.Organization.WorkloadIdentityProvider.FederationRules` (struct)
- `OpenAI.Path.Organization.WorkloadIdentityProvider.WorkloadIdentityFederationRule` (struct)
- `OpenAI.Path.Organization.WorkloadIdentityProviders` (struct)
- `OpenAI.Path.Project` (struct)
- `OpenAI.Path.Project.Group` (struct)
- `OpenAI.Path.Project.Group.Role` (struct)
- `OpenAI.Path.Project.Group.Roles` (struct)
- `OpenAI.Path.Project.Groups` (struct)
- `OpenAI.Path.Project.Role` (struct)
- `OpenAI.Path.Project.Roles` (struct)
- `OpenAI.Path.Project.User` (struct)
- `OpenAI.Path.Project.User.Role` (struct)
- `OpenAI.Path.Project.User.Roles` (struct)
- `OpenAI.Path.Project.Users` (struct)
- `OpenAI.Path.Projects` (struct)
- `OpenAI.Path.Realtime` (struct)
- `OpenAI.Path.Realtime.Call` (struct)
- `OpenAI.Path.Realtime.Calls` (struct)
- `OpenAI.Path.Realtime.ClientSecrets` (struct)
- `OpenAI.Path.Realtime.Sessions` (struct)
- `OpenAI.Path.Realtime.TranscriptionSessions` (struct)
- `OpenAI.Path.Realtime.Translations` (struct)
- `OpenAI.Path.Realtime.Translations.ClientSecrets` (struct)
- `OpenAI.Path.Response` (struct)
- `OpenAI.Path.Response.InputItems` (struct)
- `OpenAI.Path.Responses` (struct)
- `OpenAI.Path.Responses.Compact` (struct)
- `OpenAI.Path.Responses.InputTokens` (struct)
- `OpenAI.Path.Safety` (struct)
- `OpenAI.Path.Safety.Alerts` (struct)
- `OpenAI.Path.Safety.Alerts.Item` (struct)
- `OpenAI.Path.Safety.Cases` (struct)
- `OpenAI.Path.Safety.Cases.Item` (struct)
- `OpenAI.Path.Skill` (struct)
- `OpenAI.Path.Skill.Content` (struct)
- `OpenAI.Path.Skill.Version` (struct)
- `OpenAI.Path.Skill.Version.Content` (struct)
- `OpenAI.Path.Skill.Versions` (struct)
- `OpenAI.Path.Skills` (struct)
- `OpenAI.Path.Thread` (struct)
- `OpenAI.Path.Thread.Message` (struct)
- `OpenAI.Path.Thread.Messages` (struct)
- `OpenAI.Path.Thread.Run` (struct)
- `OpenAI.Path.Thread.Run.Step` (struct)
- `OpenAI.Path.Thread.Run.Steps` (struct)
- `OpenAI.Path.Thread.Runs` (struct)
- `OpenAI.Path.Threads` (struct)
- `OpenAI.Path.Threads.Runs` (struct)
- `OpenAI.Path.Upload` (struct)
- `OpenAI.Path.Uploads` (struct)
- `OpenAI.Path.Vault` (struct)
- `OpenAI.Path.Vault.Credential` (struct)
- `OpenAI.Path.Vault.Credentials` (struct)
- `OpenAI.Path.Vaults` (struct)
- `OpenAI.Path.VectorStore` (struct)
- `OpenAI.Path.VectorStore.Batch` (struct)
- `OpenAI.Path.VectorStore.Batch.Files` (struct)
- `OpenAI.Path.VectorStore.File` (struct)
- `OpenAI.Path.VectorStore.File.Content` (struct)
- `OpenAI.Path.VectorStore.FileBatches` (struct)
- `OpenAI.Path.VectorStore.Files` (struct)
- `OpenAI.Path.VectorStores` (struct)
- `OpenAI.Path.Video` (struct)
- `OpenAI.Path.Video.Content` (struct)
- `OpenAI.Path.Videos` (struct)
- `OpenAI.Path.Videos.Character` (struct)
- `OpenAI.Path.Videos.Characters` (struct)
- `OpenAI.Path.Videos.Edits` (struct)
- `OpenAI.Path.Videos.Extensions` (struct)
- `OpenAI.Path.WebhookEndpoint` (struct)
- `OpenAI.Path.WebhookEndpoints` (struct)
- `OpenAI.Path.WebhookEventTypes` (struct)
- `OpenAIContracts` (enum)
- `OpenAIContracts.API` (struct)
- `OpenAIContracts.API.Agents` (typealias)
- `OpenAIContracts.API.Assistants` (typealias)
- `OpenAIContracts.API.Audio` (typealias)
- `OpenAIContracts.API.Batches` (typealias)
- `OpenAIContracts.API.Chat` (typealias)
- `OpenAIContracts.API.Chatkit` (typealias)
- `OpenAIContracts.API.Completions` (typealias)
- `OpenAIContracts.API.Containers` (typealias)
- `OpenAIContracts.API.ContentProvenanceChecks` (typealias)
- `OpenAIContracts.API.Conversations` (typealias)
- `OpenAIContracts.API.Decisions` (typealias)
- `OpenAIContracts.API.Embeddings` (typealias)
- `OpenAIContracts.API.Evals` (typealias)
- `OpenAIContracts.API.Files` (typealias)
- `OpenAIContracts.API.FineTuning` (typealias)
- `OpenAIContracts.API.Images` (typealias)
- `OpenAIContracts.API.Interface` (protocol)
- `OpenAIContracts.API.Live` (typealias)
- `OpenAIContracts.API.Models` (typealias)
- `OpenAIContracts.API.Moderations` (typealias)
- `OpenAIContracts.API.Organization` (typealias)
- `OpenAIContracts.API.Projects` (typealias)
- `OpenAIContracts.API.Realtime` (typealias)
- `OpenAIContracts.API.Responses` (typealias)
- `OpenAIContracts.API.Safety` (typealias)
- `OpenAIContracts.API.Skills` (typealias)
- `OpenAIContracts.API.Threads` (typealias)
- `OpenAIContracts.API.Uploads` (typealias)
- `OpenAIContracts.API.Vaults` (typealias)
- `OpenAIContracts.API.VectorStores` (typealias)
- `OpenAIContracts.API.Videos` (typealias)
- `OpenAIContracts.API.WebhookEndpoints` (typealias)
- `OpenAIContracts.API.WebhookEventTypes` (typealias)

### OpenAI_Language_Model

- `OpenAIContracts2.Chat.Completions.Settings` (struct)

## Operations

### `OpenAIContracts1.Organization.AdminApiKeys`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(keyId:)`: `GET /`
- `delete(keyId:)`: `DELETE /`

### `OpenAIContracts1.Organization.AuditLogs`

- `list(_:)`: `GET /`

### `OpenAIContracts1.Organization.Certificates`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(certificateId:_:)`: `GET /`
- `update(certificateId:_:)`: `POST /`
- `delete(certificateId:)`: `DELETE /`

### `OpenAIContracts1.Organization.Certificates.Activate`

- `create(_:)`: `POST /`

### `OpenAIContracts1.Organization.Certificates.Deactivate`

- `create(_:)`: `POST /`

### `OpenAIContracts1.Organization.Costs`

- `get(_:)`: `GET /`

### `OpenAIContracts1.Organization.DataRetention`

- `get()`: `GET /`
- `update(_:)`: `POST /`

### `OpenAIContracts1.Organization.ExternalKeys`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(externalKeyId:)`: `GET /`
- `delete(externalKeyId:)`: `DELETE /`
- `validate(externalKeyId:)`: `POST /`

### `OpenAIContracts1.Organization.Groups`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(groupId:)`: `GET /`
- `update(groupId:_:)`: `POST /`
- `delete(groupId:)`: `DELETE /`

### `OpenAIContracts1.Organization.Groups.Roles`

- `list(groupId:_:)`: `GET /`
- `create(groupId:_:)`: `POST /`
- `get(groupId:roleId:)`: `GET /`
- `delete(groupId:roleId:)`: `DELETE /`

### `OpenAIContracts1.Organization.Groups.Users`

- `list(groupId:_:)`: `GET /`
- `create(groupId:_:)`: `POST /`
- `get(groupId:userId:)`: `GET /`
- `delete(groupId:userId:)`: `DELETE /`

### `OpenAIContracts1.Organization.Invites`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(inviteId:)`: `GET /`
- `delete(inviteId:)`: `DELETE /`

### `OpenAIContracts1.Organization.Projects`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(projectId:)`: `GET /`
- `update(projectId:_:)`: `POST /`
- `archive(projectId:)`: `POST /`

### `OpenAIContracts1.Organization.Projects.ApiKeyExpiryPolicy`

- `get(projectId:)`: `GET /`

### `OpenAIContracts1.Organization.Projects.ApiKeys`

- `list(projectId:_:)`: `GET /`
- `get(projectId:apiKeyId:_:)`: `GET /`
- `update(projectId:apiKeyId:_:)`: `POST /`
- `delete(projectId:apiKeyId:)`: `DELETE /`

### `OpenAIContracts1.Organization.Projects.Certificates`

- `list(projectId:_:)`: `GET /`

### `OpenAIContracts1.Organization.Projects.Certificates.Activate`

- `create(projectId:_:)`: `POST /`

### `OpenAIContracts1.Organization.Projects.Certificates.Deactivate`

- `create(projectId:_:)`: `POST /`

### `OpenAIContracts1.Organization.Projects.DataRetention`

- `get(projectId:)`: `GET /`
- `update(projectId:_:)`: `POST /`

### `OpenAIContracts1.Organization.Projects.Groups`

- `list(projectId:_:)`: `GET /`
- `create(projectId:_:)`: `POST /`
- `get(projectId:groupId:_:)`: `GET /`
- `delete(projectId:groupId:)`: `DELETE /`

### `OpenAIContracts1.Organization.Projects.Health.AlertRules`

- `get(projectId:_:)`
- `create(projectId:_:)`: `POST /`
- `get(projectId:alertRuleId:)`
- `update(projectId:alertRuleId:_:)`: `POST /`
- `delete(projectId:alertRuleId:_:)`: `DELETE /`

### `OpenAIContracts1.Organization.Projects.Health.Alerts`

- `get(projectId:alertId:)`: `GET /`

### `OpenAIContracts1.Organization.Projects.HostedToolPermissions`

- `get(projectId:)`: `GET /`
- `update(projectId:_:)`: `POST /`

### `OpenAIContracts1.Organization.Projects.ModelPermissions`

- `get(projectId:)`: `GET /`
- `update(projectId:_:)`: `POST /`
- `delete(projectId:)`: `DELETE /`

### `OpenAIContracts1.Organization.Projects.RateLimits`

- `list(projectId:_:)`: `GET /`
- `update(projectId:rateLimitId:_:)`: `POST /`

### `OpenAIContracts1.Organization.Projects.ServiceAccounts`

- `list(projectId:_:)`: `GET /`
- `create(projectId:_:)`: `POST /`
- `get(projectId:serviceAccountId:)`: `GET /`
- `update(projectId:serviceAccountId:_:)`: `POST /`
- `delete(projectId:serviceAccountId:)`: `DELETE /`
- `apiKeys(projectId:serviceAccountId:_:)`: `POST /`

### `OpenAIContracts1.Organization.Projects.ServiceTierSettings`

- `get(projectId:)`: `GET /`
- `update(projectId:_:)`: `POST /`

### `OpenAIContracts1.Organization.Projects.SpendAlerts`

- `list(projectId:_:)`: `GET /`
- `create(projectId:_:)`: `POST /`
- `get(projectId:alertId:)`: `GET /`
- `update(projectId:alertId:_:)`: `POST /`
- `delete(projectId:alertId:)`: `DELETE /`

### `OpenAIContracts1.Organization.Projects.SpendLimit`

- `get(projectId:)`: `GET /`
- `update(projectId:_:)`: `POST /`
- `delete(projectId:)`: `DELETE /`

### `OpenAIContracts1.Organization.Projects.TextWatermarking`

- `get(projectId:)`: `GET /`
- `update(projectId:_:)`: `POST /`

### `OpenAIContracts1.Organization.Projects.Users`

- `get(projectId:_:)`
- `create(projectId:_:)`: `POST /`
- `get(projectId:userId:)`
- `update(projectId:userId:_:)`: `POST /`
- `delete(projectId:userId:)`: `DELETE /`

### `OpenAIContracts1.Organization.Roles`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(roleId:)`: `GET /`
- `update(roleId:_:)`: `POST /`
- `delete(roleId:)`: `DELETE /`

### `OpenAIContracts1.Organization.SpendAlerts`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(alertId:)`: `GET /`
- `update(alertId:_:)`: `POST /`
- `delete(alertId:)`: `DELETE /`

### `OpenAIContracts1.Organization.Usage.AudioSpeeches`

- `get(_:)`: `GET /`

### `OpenAIContracts1.Organization.Usage.AudioTranscriptions`

- `get(_:)`: `GET /`

### `OpenAIContracts1.Organization.Usage.CodeInterpreterSessions`

- `get(_:)`: `GET /`

### `OpenAIContracts1.Organization.Usage.Completions`

- `get(_:)`: `GET /`

### `OpenAIContracts1.Organization.Usage.Decisions`

- `get(_:)`: `GET /`

### `OpenAIContracts1.Organization.Usage.Embeddings`

- `get(_:)`: `GET /`

### `OpenAIContracts1.Organization.Usage.FileSearchCalls`

- `get(_:)`: `GET /`

### `OpenAIContracts1.Organization.Usage.Images`

- `get(_:)`: `GET /`

### `OpenAIContracts1.Organization.Usage.Moderations`

- `get(_:)`: `GET /`

### `OpenAIContracts1.Organization.Usage.VectorStores`

- `get(_:)`: `GET /`

### `OpenAIContracts1.Organization.Usage.WebSearchCalls`

- `get(_:)`: `GET /`

### `OpenAIContracts1.Organization.Users`

- `list(_:)`: `GET /`
- `get(userId:)`: `GET /`
- `update(userId:_:)`: `POST /`
- `delete(userId:)`: `DELETE /`

### `OpenAIContracts1.Organization.Users.Roles`

- `list(userId:_:)`: `GET /`
- `create(userId:_:)`: `POST /`
- `get(userId:roleId:)`: `GET /`
- `delete(userId:roleId:)`: `DELETE /`

### `OpenAIContracts2.Assistants`

- `get(_:)`
- `create(_:)`: `POST /`
- `get(assistantId:)`
- `update(assistantId:_:)`: `POST /`
- `delete(assistantId:)`: `DELETE /`

### `OpenAIContracts2.Audio.Speech`

- `createStream(_:)`: `POST /`
- `create(_:)`: `POST /`

### `OpenAIContracts2.Audio.Transcriptions`

- `createStream(_:)`: `POST /`
- `create(_:)`: `POST /`

### `OpenAIContracts2.Audio.Translations`

- `create(_:)`: `POST /`

### `OpenAIContracts2.Audio.VoiceConsents`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(consentId:)`: `GET /`
- `update(consentId:_:)`: `POST /`
- `delete(consentId:)`: `DELETE /`

### `OpenAIContracts2.Audio.Voices`

- `create(_:)`: `POST /`
- `delete(voiceId:)`: `DELETE /`

### `OpenAIContracts2.Batches`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(batchId:)`: `GET /`
- `cancel(batchId:)`: `POST /`

### `OpenAIContracts2.Chat.Completions`

- `list(_:)`: `GET /`
- `createStream(_:)`: `POST /`
- `create(_:)`: `POST /`
- `get(completionId:)`: `GET /`
- `update(completionId:_:)`: `POST /`
- `delete(completionId:)`: `DELETE /`

### `OpenAIContracts2.Chat.Completions.Messages`

- `list(completionId:_:)`: `GET /`

### `OpenAIContracts2.Completions`

- `createStream(_:)`: `POST /`
- `create(_:)`: `POST /`

### `OpenAIContracts2.Containers`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(containerId:)`: `GET /`
- `delete(containerId:)`: `DELETE /`

### `OpenAIContracts2.Containers.Files`

- `list(containerId:_:)`: `GET /`
- `create(containerId:_:)`: `POST /`
- `get(containerId:fileId:)`: `GET /`
- `delete(containerId:fileId:)`: `DELETE /`

### `OpenAIContracts2.Containers.Files.Content`

- `get(containerId:fileId:)`: `GET /`

### `OpenAIContracts2.Conversations`

- `create(_:)`: `POST /`
- `get(conversationId:)`: `GET /`
- `update(conversationId:_:)`: `POST /`
- `delete(conversationId:)`: `DELETE /`

### `OpenAIContracts2.Conversations.Items`

- `list(conversationId:_:)`: `GET /`
- `create(conversationId:_:_:)`: `POST /`
- `get(conversationId:itemId:_:)`: `GET /`
- `delete(conversationId:itemId:)`: `DELETE /`

### `OpenAIContracts2.Embeddings`

- `create(_:)`: `POST /`

### `OpenAIContracts2.Organization.ApiKeyExpiryPolicy`

- `get()`: `GET /`

### `OpenAIContracts2.Organization.ApiKeySettings`

- `get()`: `GET /`
- `update(_:)`: `POST /`

### `OpenAIContracts2.Organization.ExternalStorage`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(externalStorageId:)`: `GET /`
- `delete(externalStorageId:)`: `DELETE /`
- `validate(externalStorageId:)`: `POST /`

### `OpenAIContracts2.Organization.Health.AlertRules`

- `get(_:)`
- `create(_:)`: `POST /`
- `get(alertRuleId:)`
- `update(alertRuleId:_:)`: `POST /`
- `delete(alertRuleId:_:)`: `DELETE /`

### `OpenAIContracts2.Organization.Health.Alerts`

- `get(alertId:)`: `GET /`

### `OpenAIContracts2.Organization.ServiceTierSettings`

- `get()`: `GET /`
- `update(_:)`: `POST /`

### `OpenAIContracts2.Organization.SpendLimit`

- `get()`: `GET /`
- `update(_:)`: `POST /`
- `delete()`: `DELETE /`

### `OpenAIContracts2.Organization.TextWatermarking`

- `get()`: `GET /`
- `update(_:)`: `POST /`

### `OpenAIContracts2.Organization.WebhookEndpoints`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(webhookEndpointId:)`: `GET /`
- `update(webhookEndpointId:_:)`: `POST /`
- `delete(webhookEndpointId:)`: `DELETE /`
- `rotateSecret(webhookEndpointId:_:)`: `POST /`
- `test(webhookEndpointId:_:)`: `POST /`

### `OpenAIContracts2.Organization.WebhookEventTypes`

- `list()`: `GET /`

### `OpenAIContracts2.Organization.WorkloadIdentityProviders`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(workloadIdentityProviderId:)`: `GET /`
- `update(workloadIdentityProviderId:_:)`: `POST /`
- `delete(workloadIdentityProviderId:)`: `DELETE /`

### `OpenAIContracts2.Organization.WorkloadIdentityProviders.FederationRules`

- `list(workloadIdentityProviderId:_:)`: `GET /`
- `create(workloadIdentityProviderId:_:)`: `POST /`
- `get(workloadIdentityProviderId:workloadIdentityFederationRuleId:)`: `GET /`
- `update(workloadIdentityProviderId:workloadIdentityFederationRuleId:_:)`: `POST /`
- `delete(workloadIdentityProviderId:workloadIdentityFederationRuleId:)`: `DELETE /`

### `OpenAIContracts2.Responses`

- `createBetaStream(_:_:)`: `POST /`
- `createBeta(_:_:)`: `POST /`
- `getBetaStream(responseId:_:_:)`: `GET /`
- `getBeta(responseId:_:_:)`: `GET /`
- `deleteBeta(responseId:_:)`: `DELETE /`
- `cancelBeta(responseId:_:)`: `POST /`
- `createStream(_:)`: `POST /`
- `create(_:)`: `POST /`
- `getStream(responseId:_:)`: `GET /`
- `get(responseId:_:)`: `GET /`
- `delete(responseId:)`: `DELETE /`
- `cancel(responseId:)`: `POST /`

### `OpenAIContracts2.Responses.Compact`

- `createBeta(_:_:)`: `POST /`
- `create(_:)`: `POST /`

### `OpenAIContracts2.Responses.InputItems`

- `listBeta(responseId:_:_:)`: `GET /`
- `list(responseId:_:)`: `GET /`

### `OpenAIContracts2.Responses.InputTokens`

- `createBeta(_:_:)`: `POST /`
- `create(_:)`: `POST /`

### `OpenAIContracts3.Evals`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(evalId:)`: `GET /`
- `update(evalId:_:)`: `POST /`
- `delete(evalId:)`: `DELETE /`

### `OpenAIContracts3.Evals.Runs`

- `list(evalId:_:)`: `GET /`
- `create(evalId:_:)`: `POST /`
- `get(evalId:runId:)`: `GET /`
- `delete(evalId:runId:)`: `DELETE /`
- `cancel(evalId:runId:)`: `POST /`

### `OpenAIContracts3.Evals.Runs.OutputItems`

- `list(evalId:runId:_:)`: `GET /`
- `get(evalId:runId:outputItemId:)`: `GET /`

### `OpenAIContracts3.Files`

- `get(_:)`
- `create(_:)`: `POST /`
- `get(fileId:)`
- `delete(fileId:)`: `DELETE /`

### `OpenAIContracts3.Files.Content`

- `get(fileId:)`: `GET /`

### `OpenAIContracts3.FineTuning.Alpha.Graders.Run`

- `create(_:)`: `POST /`

### `OpenAIContracts3.FineTuning.Alpha.Graders.Validate`

- `create(_:)`: `POST /`

### `OpenAIContracts3.FineTuning.Checkpoints.Permissions`

- `list(fineTunedModelCheckpoint:_:)`: `GET /`
- `create(fineTunedModelCheckpoint:_:)`: `POST /`
- `delete(fineTunedModelCheckpoint:permissionId:)`: `DELETE /`

### `OpenAIContracts3.FineTuning.Jobs`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(fineTuningJobId:)`: `GET /`
- `cancel(fineTuningJobId:)`: `POST /`
- `pause(fineTuningJobId:)`: `POST /`
- `resume(fineTuningJobId:)`: `POST /`

### `OpenAIContracts3.FineTuning.Jobs.Checkpoints`

- `list(fineTuningJobId:_:)`: `GET /`

### `OpenAIContracts3.FineTuning.Jobs.Events`

- `list(fineTuningJobId:_:)`: `GET /`

### `OpenAIContracts3.Images.Edits`

- `createStream(_:)`: `POST /`
- `create(_:)`: `POST /`

### `OpenAIContracts3.Images.Generations`

- `createStream(_:)`: `POST /`
- `create(_:)`: `POST /`

### `OpenAIContracts3.Images.Variations`

- `create(_:)`: `POST /`

### `OpenAIContracts3.Live.Sessions`

- `create(_:)`: `POST /`
- `accept(sessionId:_:)`: `POST /`
- `fork(sessionId:_:)`: `POST /`
- `hangup(sessionId:)`: `POST /`
- `refer(sessionId:_:)`: `POST /`
- `reject(sessionId:_:)`: `POST /`

### `OpenAIContracts3.Live.Sessions.Content`

- `get(sessionId:)`: `GET /`

### `OpenAIContracts3.Models`

- `list(_:)`: `GET /`
- `get(model:)`: `GET /`
- `delete(model:)`: `DELETE /`

### `OpenAIContracts3.Moderations`

- `create(_:)`: `POST /`

### `OpenAIContracts3.Projects.Groups.Roles`

- `list(projectId:groupId:_:)`: `GET /`
- `create(projectId:groupId:_:)`: `POST /`
- `get(projectId:groupId:roleId:)`: `GET /`
- `delete(projectId:groupId:roleId:)`: `DELETE /`

### `OpenAIContracts3.Projects.Roles`

- `list(projectId:_:)`: `GET /`
- `create(projectId:_:)`: `POST /`
- `get(projectId:roleId:)`: `GET /`
- `update(projectId:roleId:_:)`: `POST /`
- `delete(projectId:roleId:)`: `DELETE /`

### `OpenAIContracts3.Projects.Users.Roles`

- `list(projectId:userId:_:)`: `GET /`
- `create(projectId:userId:_:)`: `POST /`
- `get(projectId:userId:roleId:)`: `GET /`
- `delete(projectId:userId:roleId:)`: `DELETE /`

### `OpenAIContracts3.Realtime.Calls`

- `create(_:)`: `POST /`
- `accept(callId:_:)`: `POST /`
- `hangup(callId:)`: `POST /`
- `refer(callId:_:)`: `POST /`
- `reject(callId:_:)`: `POST /`

### `OpenAIContracts3.Realtime.ClientSecrets`

- `create(_:)`: `POST /`

### `OpenAIContracts3.Realtime.Sessions`

- `create(_:)`: `POST /`

### `OpenAIContracts3.Realtime.TranscriptionSessions`

- `create(_:)`: `POST /`

### `OpenAIContracts3.Realtime.Translations.ClientSecrets`

- `create(_:)`: `POST /`

### `OpenAIContracts3.Threads`

- `create(_:)`: `POST /`
- `get(threadId:)`: `GET /`
- `update(threadId:_:)`: `POST /`
- `delete(threadId:)`: `DELETE /`

### `OpenAIContracts3.Threads.Messages`

- `get(threadId:_:)`
- `create(threadId:_:)`: `POST /`
- `get(threadId:messageId:)`
- `update(threadId:messageId:_:)`: `POST /`
- `delete(threadId:messageId:)`: `DELETE /`

### `OpenAIContracts3.Threads.Runs`

- `createStream(_:)`
- `create(_:)`
- `get(threadId:_:)`
- `createStream(threadId:_:_:)`
- `create(threadId:_:_:)`
- `get(threadId:runId:)`
- `update(threadId:runId:_:)`: `POST /`
- `cancel(threadId:runId:)`: `POST /`
- `submitToolOutputsStream(threadId:runId:_:)`: `POST /`
- `submitToolOutputs(threadId:runId:_:)`: `POST /`

### `OpenAIContracts3.Threads.Runs.Steps`

- `get(threadId:runId:_:)`
- `get(threadId:runId:stepId:_:)`

### `OpenAIContracts3.Uploads`

- `create(_:)`: `POST /`
- `cancel(uploadId:)`: `POST /`
- `complete(uploadId:_:)`: `POST /`
- `parts(uploadId:_:)`: `POST /`

### `OpenAIContracts3.VectorStores`

- `get(_:)`
- `create(_:)`: `POST /`
- `get(vectorStoreId:)`
- `update(vectorStoreId:_:)`: `POST /`
- `delete(vectorStoreId:)`: `DELETE /`
- `search(vectorStoreId:_:)`: `POST /`

### `OpenAIContracts3.VectorStores.FileBatches`

- `create(vectorStoreId:_:)`: `POST /`
- `get(vectorStoreId:batchId:)`: `GET /`
- `cancel(vectorStoreId:batchId:)`: `POST /`

### `OpenAIContracts3.VectorStores.FileBatches.Files`

- `get(vectorStoreId:batchId:_:)`: `GET /`

### `OpenAIContracts3.VectorStores.Files`

- `get(vectorStoreId:_:)`
- `create(vectorStoreId:_:)`: `POST /`
- `get(vectorStoreId:fileId:)`
- `update(vectorStoreId:fileId:_:)`: `POST /`
- `delete(vectorStoreId:fileId:)`: `DELETE /`

### `OpenAIContracts3.VectorStores.Files.Content`

- `get(vectorStoreId:fileId:)`: `GET /`

### `OpenAIContracts4.Agents`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(agentId:)`: `GET /`
- `update(agentId:_:)`: `POST /`
- `delete(agentId:)`: `DELETE /`

### `OpenAIContracts4.Agents.Automations`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(automationId:)`: `GET /`
- `update(automationId:_:)`: `POST /`
- `delete(automationId:)`: `DELETE /`
- `pause(automationId:)`: `POST /`
- `resume(automationId:)`: `POST /`

### `OpenAIContracts4.Agents.Automations.Invocations`

- `list(automationId:_:)`: `GET /`
- `create(automationId:)`: `POST /`
- `get(automationId:invocationId:)`: `GET /`

### `OpenAIContracts4.Agents.Environments`

- `list(_:)`: `GET /`
- `create(_:_:)`: `POST /`
- `get(environmentId:)`: `GET /`

### `OpenAIContracts4.Agents.Environments.Files`

- `get(environmentId:_:)`: `GET /`
- `update(environmentId:_:)`: `POST /`

### `OpenAIContracts4.Agents.Environments.Templates`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(environmentTemplateId:)`: `GET /`
- `update(environmentTemplateId:_:)`: `POST /`
- `delete(environmentTemplateId:)`: `DELETE /`

### `OpenAIContracts4.Agents.HistoryStores`

- `get(_:)`
- `create(_:)`: `POST /`
- `get(storeId:)`
- `update(storeId:_:)`: `POST /`
- `delete(storeId:)`: `DELETE /`

### `OpenAIContracts4.Agents.HistoryStores.Sessions`

- `get(storeId:_:)`: `GET /`

### `OpenAIContracts4.Agents.MemoryStores`

- `get(_:)`
- `create(_:)`: `POST /`
- `get(storeId:)`
- `update(storeId:_:)`: `POST /`

### `OpenAIContracts4.Agents.MemoryStores.Notes`

- `list(storeId:_:)`: `GET /`
- `create(storeId:_:)`: `POST /`
- `get(storeId:noteId:)`: `GET /`
- `update(storeId:noteId:_:)`: `POST /`
- `delete(storeId:noteId:_:)`: `DELETE /`

### `OpenAIContracts4.Agents.Sessions`

- `list(_:)`: `GET /`
- `createStream(_:)`: `POST /`
- `create(_:)`: `POST /`
- `get(sessionId:)`: `GET /`
- `update(sessionId:_:)`: `POST /`
- `delete(sessionId:)`: `DELETE /`

### `OpenAIContracts4.Agents.Sessions.Artifacts`

- `list(sessionId:_:)`: `GET /`
- `get(sessionId:artifactId:)`: `GET /`
- `delete(sessionId:artifactId:)`: `DELETE /`

### `OpenAIContracts4.Agents.Sessions.Artifacts.Content`

- `get(sessionId:artifactId:)`: `GET /`

### `OpenAIContracts4.Agents.Sessions.Events`

- `get(sessionId:_:)`: `GET /`
- `update(sessionId:_:_:)`: `POST /`

### `OpenAIContracts4.Agents.Sessions.Items`

- `list(sessionId:_:)`: `GET /`

### `OpenAIContracts4.Agents.Sessions.Outcomes.Evaluations`

- `list(sessionId:outcomeId:_:)`: `GET /`
- `get(sessionId:outcomeId:evaluationId:)`: `GET /`

### `OpenAIContracts4.Agents.Sessions.Subagents`

- `list(sessionId:_:)`: `GET /`
- `get(sessionId:subagentId:)`: `GET /`

### `OpenAIContracts4.Agents.Sessions.Subagents.Items`

- `list(sessionId:subagentId:_:)`: `GET /`

### `OpenAIContracts4.Agents.Sessions.Subagents.Turns`

- `list(sessionId:subagentId:_:)`: `GET /`
- `get(sessionId:subagentId:turnId:)`: `GET /`

### `OpenAIContracts4.Agents.Sessions.Subagents.Turns.Items`

- `list(sessionId:subagentId:turnId:_:)`: `GET /`

### `OpenAIContracts4.Agents.Sessions.Traces`

- `list(sessionId:_:)`: `GET /`

### `OpenAIContracts4.Agents.Sessions.Turns`

- `list(sessionId:_:)`: `GET /`
- `get(sessionId:turnId:)`: `GET /`

### `OpenAIContracts4.Agents.Sessions.Turns.Items`

- `list(sessionId:turnId:_:)`: `GET /`

### `OpenAIContracts4.Chatkit.Sessions`

- `cancel(sessionId:)`: `POST /`
- `create(_:)`: `POST /`

### `OpenAIContracts4.Chatkit.Threads`

- `get(threadId:)`: `GET /`
- `delete(threadId:)`: `DELETE /`
- `list(_:)`: `GET /`

### `OpenAIContracts4.Chatkit.Threads.Items`

- `list(threadId:_:)`: `GET /`

### `OpenAIContracts4.ContentProvenanceChecks`

- `create(_:)`: `POST /`

### `OpenAIContracts4.Decisions`

- `create(_:)`: `POST /`

### `OpenAIContracts4.Safety.Alerts`

- `get(id:)`: `GET /`

### `OpenAIContracts4.Safety.CasesValue`

- `get(id:)`: `GET /`

### `OpenAIContracts4.Skills`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(skillId:)`: `GET /`
- `update(skillId:_:)`: `POST /`
- `delete(skillId:)`: `DELETE /`

### `OpenAIContracts4.Skills.Content`

- `get(skillId:)`: `GET /`

### `OpenAIContracts4.Skills.Versions`

- `list(skillId:_:)`: `GET /`
- `create(skillId:_:)`: `POST /`
- `get(skillId:version:)`: `GET /`
- `delete(skillId:version:)`: `DELETE /`

### `OpenAIContracts4.Skills.Versions.Content`

- `get(skillId:version:)`: `GET /`

### `OpenAIContracts4.Vaults`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(vaultId:)`: `GET /`
- `update(vaultId:_:)`: `POST /`
- `delete(vaultId:)`: `DELETE /`

### `OpenAIContracts4.Vaults.Credentials`

- `list(vaultId:_:)`: `GET /`
- `create(vaultId:_:)`: `POST /`
- `get(vaultId:credentialId:)`: `GET /`
- `update(vaultId:credentialId:_:)`: `POST /`
- `delete(vaultId:credentialId:)`: `DELETE /`

### `OpenAIContracts4.Videos`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(videoId:)`: `GET /`
- `delete(videoId:)`: `DELETE /`
- `remix(videoId:_:)`: `POST /`

### `OpenAIContracts4.Videos.Characters`

- `create(_:)`: `POST /`
- `get(characterId:)`: `GET /`

### `OpenAIContracts4.Videos.Content`

- `get(videoId:_:)`: `GET /`

### `OpenAIContracts4.Videos.Edits`

- `create(_:)`: `POST /`

### `OpenAIContracts4.Videos.Extensions`

- `create(_:)`: `POST /`

### `OpenAIContracts4.WebhookEndpoints`

- `list(_:)`: `GET /`
- `create(_:)`: `POST /`
- `get(webhookEndpointId:)`: `GET /`
- `update(webhookEndpointId:_:)`: `POST /`
- `delete(webhookEndpointId:)`: `DELETE /`
- `rotateSecret(webhookEndpointId:_:)`: `POST /`
- `test(webhookEndpointId:_:)`: `POST /`

### `OpenAIContracts4.WebhookEventTypes`

- `list()`: `GET /`

### `OpenAIContracts5.Organization`

- `get()`: `GET /`
- `update(_:)`: `POST /`

## Laws

- `OpenAI.API.Laws.reads(_:)`

## Notice

The API description in `Tests/Fixtures/openapi.yaml` keeps its own licence, MIT (`Tests/Fixtures/LICENSE-MIT`, with `Tests/Fixtures/NOTICE.md`). Our AGPL and commercial licence cover only what we add.
