public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI {
    public enum SessionEvent: Hashable, Sendable, JSON.Coded {
        indirect case sessionEventAgentSessionOutcomeSet(OpenAI.SessionEventAgentSessionOutcomeSet)
        indirect case sessionEventAgentSessionOutcomeCleared(OpenAI.SessionEventAgentSessionOutcomeCleared)
        indirect case sessionEventAgentSessionOutcomeEvaluationStarted(OpenAI.SessionEventAgentSessionOutcomeEvaluationStarted)
        indirect case sessionEventAgentSessionOutcomeEvaluationHeartbeat(OpenAI.SessionEventAgentSessionOutcomeEvaluationHeartbeat)
        indirect case sessionEventAgentSessionOutcomeEvaluationCompleted(OpenAI.SessionEventAgentSessionOutcomeEvaluationCompleted)
        indirect case sessionEventAgentSessionOutcomeEvaluationFailed(OpenAI.SessionEventAgentSessionOutcomeEvaluationFailed)
        indirect case sessionEventAgentSessionOutcomeEvaluationInterrupted(OpenAI.SessionEventAgentSessionOutcomeEvaluationInterrupted)
        indirect case sessionEventError(OpenAI.SessionEventError)
        indirect case sessionEventAgentSessionBudgetConsumedPercentage(OpenAI.SessionEventAgentSessionBudgetConsumedPercentage)
        indirect case sessionEventAgentSessionEnvironmentReady(OpenAI.SessionEventAgentSessionEnvironmentReady)
        indirect case sessionEventAgentSessionEnvironmentSuspended(OpenAI.SessionEventAgentSessionEnvironmentSuspended)
        indirect case sessionEventAgentSessionEnvironmentExpired(OpenAI.SessionEventAgentSessionEnvironmentExpired)
        indirect case sessionEventAgentSessionEnvironmentReset(OpenAI.SessionEventAgentSessionEnvironmentReset)
        indirect case sessionEventAgentOutputCommandExecutionOutputDelta(OpenAI.SessionEventAgentOutputCommandExecutionOutputDelta)
        indirect case sessionEventAgentSessionCreated(OpenAI.SessionEventAgentSessionCreated)
        indirect case sessionEventAgentSessionTurnCreated(OpenAI.SessionEventAgentSessionTurnCreated)
        indirect case sessionEventAgentSessionTurnInProgress(OpenAI.SessionEventAgentSessionTurnInProgress)
        indirect case sessionEventAgentSessionTurnCompleted(OpenAI.SessionEventAgentSessionTurnCompleted)
        indirect case sessionEventAgentSessionTurnFailed(OpenAI.SessionEventAgentSessionTurnFailed)
        indirect case sessionEventAgentSessionTurnCancelled(OpenAI.SessionEventAgentSessionTurnCancelled)
        indirect case sessionEventAgentSessionTurnItemAdded(OpenAI.SessionEventAgentSessionTurnItemAdded)
        indirect case sessionEventAgentSessionExpired(OpenAI.SessionEventAgentSessionExpired)
        indirect case sessionEventAgentSessionIdle(OpenAI.SessionEventAgentSessionIdle)
        indirect case sessionEventAgentSessionBudgetReached(OpenAI.SessionEventAgentSessionBudgetReached)
        indirect case sessionEventAgentSessionInProgress(OpenAI.SessionEventAgentSessionInProgress)
        indirect case sessionEventAgentSessionRequiresAction(OpenAI.SessionEventAgentSessionRequiresAction)
        indirect case sessionEventAgentSessionFailed(OpenAI.SessionEventAgentSessionFailed)
        indirect case sessionEventAgentSessionEnvironmentPending(OpenAI.SessionEventAgentSessionEnvironmentPending)
        indirect case sessionEventAgentSessionEnvironmentConnected(OpenAI.SessionEventAgentSessionEnvironmentConnected)
        indirect case sessionEventAgentSessionEnvironmentDisconnected(OpenAI.SessionEventAgentSessionEnvironmentDisconnected)
        indirect case sessionEventAgentSessionEnvironmentFailed(OpenAI.SessionEventAgentSessionEnvironmentFailed)
        indirect case sessionEventAgentSessionSubagentCreated(OpenAI.SessionEventAgentSessionSubagentCreated)
        indirect case sessionEventAgentSessionSubagentActive(OpenAI.SessionEventAgentSessionSubagentActive)
        indirect case sessionEventAgentSessionSubagentClosed(OpenAI.SessionEventAgentSessionSubagentClosed)
        indirect case sessionEventAgentSessionTurnItemDone(OpenAI.SessionEventAgentSessionTurnItemDone)
        indirect case sessionEventAgentSessionTurnContentPartAdded(OpenAI.SessionEventAgentSessionTurnContentPartAdded)
        indirect case sessionEventAgentSessionTurnContentPartDone(OpenAI.SessionEventAgentSessionTurnContentPartDone)
        indirect case sessionEventAgentSessionTurnOutputTextDelta(OpenAI.SessionEventAgentSessionTurnOutputTextDelta)
        indirect case sessionEventAgentSessionTurnOutputTextDone(OpenAI.SessionEventAgentSessionTurnOutputTextDone)
        indirect case sessionEventAgentSessionTurnReasoningSummaryPartAdded(OpenAI.SessionEventAgentSessionTurnReasoningSummaryPartAdded)
        indirect case sessionEventAgentSessionTurnReasoningSummaryPartDone(OpenAI.SessionEventAgentSessionTurnReasoningSummaryPartDone)
        indirect case sessionEventAgentSessionTurnReasoningSummaryTextDelta(OpenAI.SessionEventAgentSessionTurnReasoningSummaryTextDelta)
        indirect case sessionEventAgentSessionTurnReasoningSummaryTextDone(OpenAI.SessionEventAgentSessionTurnReasoningSummaryTextDone)
        case other(JSON)
    }
}

extension OpenAI.SessionEvent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("agent.session.turn.content_part.added") {
                    return .sessionEventAgentSessionTurnContentPartAdded(try OpenAI.SessionEventAgentSessionTurnContentPartAdded.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.turn.content_part.done") {
                    return .sessionEventAgentSessionTurnContentPartDone(try OpenAI.SessionEventAgentSessionTurnContentPartDone.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.turn.output_text.delta") {
                    return .sessionEventAgentSessionTurnOutputTextDelta(try OpenAI.SessionEventAgentSessionTurnOutputTextDelta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.turn.output_text.done") {
                    return .sessionEventAgentSessionTurnOutputTextDone(try OpenAI.SessionEventAgentSessionTurnOutputTextDone.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.turn.reasoning_summary_part.added") {
                    return .sessionEventAgentSessionTurnReasoningSummaryPartAdded(try OpenAI.SessionEventAgentSessionTurnReasoningSummaryPartAdded.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.turn.reasoning_summary_part.done") {
                    return .sessionEventAgentSessionTurnReasoningSummaryPartDone(try OpenAI.SessionEventAgentSessionTurnReasoningSummaryPartDone.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.turn.reasoning_summary_text.delta") {
                    return .sessionEventAgentSessionTurnReasoningSummaryTextDelta(try OpenAI.SessionEventAgentSessionTurnReasoningSummaryTextDelta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.turn.reasoning_summary_text.done") {
                    return .sessionEventAgentSessionTurnReasoningSummaryTextDone(try OpenAI.SessionEventAgentSessionTurnReasoningSummaryTextDone.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.output.command_execution_output.delta") {
                    return .sessionEventAgentOutputCommandExecutionOutputDelta(try OpenAI.SessionEventAgentOutputCommandExecutionOutputDelta.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.outcome.evaluation.started") {
                    return .sessionEventAgentSessionOutcomeEvaluationStarted(try OpenAI.SessionEventAgentSessionOutcomeEvaluationStarted.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.outcome.evaluation.heartbeat") {
                    return .sessionEventAgentSessionOutcomeEvaluationHeartbeat(try OpenAI.SessionEventAgentSessionOutcomeEvaluationHeartbeat.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.outcome.evaluation.completed") {
                    return .sessionEventAgentSessionOutcomeEvaluationCompleted(try OpenAI.SessionEventAgentSessionOutcomeEvaluationCompleted.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.outcome.evaluation.failed") {
                    return .sessionEventAgentSessionOutcomeEvaluationFailed(try OpenAI.SessionEventAgentSessionOutcomeEvaluationFailed.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.outcome.evaluation.interrupted") {
                    return .sessionEventAgentSessionOutcomeEvaluationInterrupted(try OpenAI.SessionEventAgentSessionOutcomeEvaluationInterrupted.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.budget_consumed_percentage") {
                    return .sessionEventAgentSessionBudgetConsumedPercentage(try OpenAI.SessionEventAgentSessionBudgetConsumedPercentage.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.environment.reset") {
                    return .sessionEventAgentSessionEnvironmentReset(try OpenAI.SessionEventAgentSessionEnvironmentReset.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.turn.created") {
                    return .sessionEventAgentSessionTurnCreated(try OpenAI.SessionEventAgentSessionTurnCreated.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.turn.in_progress") {
                    return .sessionEventAgentSessionTurnInProgress(try OpenAI.SessionEventAgentSessionTurnInProgress.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.turn.completed") {
                    return .sessionEventAgentSessionTurnCompleted(try OpenAI.SessionEventAgentSessionTurnCompleted.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.turn.failed") {
                    return .sessionEventAgentSessionTurnFailed(try OpenAI.SessionEventAgentSessionTurnFailed.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.turn.cancelled") {
                    return .sessionEventAgentSessionTurnCancelled(try OpenAI.SessionEventAgentSessionTurnCancelled.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.turn.item.done") {
                    return .sessionEventAgentSessionTurnItemDone(try OpenAI.SessionEventAgentSessionTurnItemDone.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.outcome.set") {
                    return .sessionEventAgentSessionOutcomeSet(try OpenAI.SessionEventAgentSessionOutcomeSet.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.outcome.cleared") {
                    return .sessionEventAgentSessionOutcomeCleared(try OpenAI.SessionEventAgentSessionOutcomeCleared.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("error") { return .sessionEventError(try OpenAI.SessionEventError.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("agent.session.environment.ready") {
                    return .sessionEventAgentSessionEnvironmentReady(try OpenAI.SessionEventAgentSessionEnvironmentReady.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.environment.suspended") {
                    return .sessionEventAgentSessionEnvironmentSuspended(try OpenAI.SessionEventAgentSessionEnvironmentSuspended.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.environment.expired") {
                    return .sessionEventAgentSessionEnvironmentExpired(try OpenAI.SessionEventAgentSessionEnvironmentExpired.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.turn.item.added") {
                    return .sessionEventAgentSessionTurnItemAdded(try OpenAI.SessionEventAgentSessionTurnItemAdded.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.environment.pending") {
                    return .sessionEventAgentSessionEnvironmentPending(try OpenAI.SessionEventAgentSessionEnvironmentPending.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.environment.connected") {
                    return .sessionEventAgentSessionEnvironmentConnected(try OpenAI.SessionEventAgentSessionEnvironmentConnected.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.environment.disconnected") {
                    return .sessionEventAgentSessionEnvironmentDisconnected(try OpenAI.SessionEventAgentSessionEnvironmentDisconnected.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.environment.failed") {
                    return .sessionEventAgentSessionEnvironmentFailed(try OpenAI.SessionEventAgentSessionEnvironmentFailed.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.created") { return .sessionEventAgentSessionCreated(try OpenAI.SessionEventAgentSessionCreated.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("agent.session.expired") { return .sessionEventAgentSessionExpired(try OpenAI.SessionEventAgentSessionExpired.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("agent.session.idle") { return .sessionEventAgentSessionIdle(try OpenAI.SessionEventAgentSessionIdle.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("agent.session.budget_reached") {
                    return .sessionEventAgentSessionBudgetReached(try OpenAI.SessionEventAgentSessionBudgetReached.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.in_progress") {
                    return .sessionEventAgentSessionInProgress(try OpenAI.SessionEventAgentSessionInProgress.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.requires_action") {
                    return .sessionEventAgentSessionRequiresAction(try OpenAI.SessionEventAgentSessionRequiresAction.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.failed") { return .sessionEventAgentSessionFailed(try OpenAI.SessionEventAgentSessionFailed.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("agent.session.subagent.created") {
                    return .sessionEventAgentSessionSubagentCreated(try OpenAI.SessionEventAgentSessionSubagentCreated.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.subagent.active") {
                    return .sessionEventAgentSessionSubagentActive(try OpenAI.SessionEventAgentSessionSubagentActive.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent.session.subagent.closed") {
                    return .sessionEventAgentSessionSubagentClosed(try OpenAI.SessionEventAgentSessionSubagentClosed.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sessionEventAgentSessionOutcomeSet(let value): try OpenAI.SessionEventAgentSessionOutcomeSet.coder.json(value)
                case .sessionEventAgentSessionOutcomeCleared(let value): try OpenAI.SessionEventAgentSessionOutcomeCleared.coder.json(value)
                case .sessionEventAgentSessionOutcomeEvaluationStarted(let value): try OpenAI.SessionEventAgentSessionOutcomeEvaluationStarted.coder.json(value)
                case .sessionEventAgentSessionOutcomeEvaluationHeartbeat(let value): try OpenAI.SessionEventAgentSessionOutcomeEvaluationHeartbeat.coder.json(value)
                case .sessionEventAgentSessionOutcomeEvaluationCompleted(let value): try OpenAI.SessionEventAgentSessionOutcomeEvaluationCompleted.coder.json(value)
                case .sessionEventAgentSessionOutcomeEvaluationFailed(let value): try OpenAI.SessionEventAgentSessionOutcomeEvaluationFailed.coder.json(value)
                case .sessionEventAgentSessionOutcomeEvaluationInterrupted(let value): try OpenAI.SessionEventAgentSessionOutcomeEvaluationInterrupted.coder.json(value)
                case .sessionEventError(let value): try OpenAI.SessionEventError.coder.json(value)
                case .sessionEventAgentSessionBudgetConsumedPercentage(let value): try OpenAI.SessionEventAgentSessionBudgetConsumedPercentage.coder.json(value)
                case .sessionEventAgentSessionEnvironmentReady(let value): try OpenAI.SessionEventAgentSessionEnvironmentReady.coder.json(value)
                case .sessionEventAgentSessionEnvironmentSuspended(let value): try OpenAI.SessionEventAgentSessionEnvironmentSuspended.coder.json(value)
                case .sessionEventAgentSessionEnvironmentExpired(let value): try OpenAI.SessionEventAgentSessionEnvironmentExpired.coder.json(value)
                case .sessionEventAgentSessionEnvironmentReset(let value): try OpenAI.SessionEventAgentSessionEnvironmentReset.coder.json(value)
                case .sessionEventAgentOutputCommandExecutionOutputDelta(let value): try OpenAI.SessionEventAgentOutputCommandExecutionOutputDelta.coder.json(value)
                case .sessionEventAgentSessionCreated(let value): try OpenAI.SessionEventAgentSessionCreated.coder.json(value)
                case .sessionEventAgentSessionTurnCreated(let value): try OpenAI.SessionEventAgentSessionTurnCreated.coder.json(value)
                case .sessionEventAgentSessionTurnInProgress(let value): try OpenAI.SessionEventAgentSessionTurnInProgress.coder.json(value)
                case .sessionEventAgentSessionTurnCompleted(let value): try OpenAI.SessionEventAgentSessionTurnCompleted.coder.json(value)
                case .sessionEventAgentSessionTurnFailed(let value): try OpenAI.SessionEventAgentSessionTurnFailed.coder.json(value)
                case .sessionEventAgentSessionTurnCancelled(let value): try OpenAI.SessionEventAgentSessionTurnCancelled.coder.json(value)
                case .sessionEventAgentSessionTurnItemAdded(let value): try OpenAI.SessionEventAgentSessionTurnItemAdded.coder.json(value)
                case .sessionEventAgentSessionExpired(let value): try OpenAI.SessionEventAgentSessionExpired.coder.json(value)
                case .sessionEventAgentSessionIdle(let value): try OpenAI.SessionEventAgentSessionIdle.coder.json(value)
                case .sessionEventAgentSessionBudgetReached(let value): try OpenAI.SessionEventAgentSessionBudgetReached.coder.json(value)
                case .sessionEventAgentSessionInProgress(let value): try OpenAI.SessionEventAgentSessionInProgress.coder.json(value)
                case .sessionEventAgentSessionRequiresAction(let value): try OpenAI.SessionEventAgentSessionRequiresAction.coder.json(value)
                case .sessionEventAgentSessionFailed(let value): try OpenAI.SessionEventAgentSessionFailed.coder.json(value)
                case .sessionEventAgentSessionEnvironmentPending(let value): try OpenAI.SessionEventAgentSessionEnvironmentPending.coder.json(value)
                case .sessionEventAgentSessionEnvironmentConnected(let value): try OpenAI.SessionEventAgentSessionEnvironmentConnected.coder.json(value)
                case .sessionEventAgentSessionEnvironmentDisconnected(let value): try OpenAI.SessionEventAgentSessionEnvironmentDisconnected.coder.json(value)
                case .sessionEventAgentSessionEnvironmentFailed(let value): try OpenAI.SessionEventAgentSessionEnvironmentFailed.coder.json(value)
                case .sessionEventAgentSessionSubagentCreated(let value): try OpenAI.SessionEventAgentSessionSubagentCreated.coder.json(value)
                case .sessionEventAgentSessionSubagentActive(let value): try OpenAI.SessionEventAgentSessionSubagentActive.coder.json(value)
                case .sessionEventAgentSessionSubagentClosed(let value): try OpenAI.SessionEventAgentSessionSubagentClosed.coder.json(value)
                case .sessionEventAgentSessionTurnItemDone(let value): try OpenAI.SessionEventAgentSessionTurnItemDone.coder.json(value)
                case .sessionEventAgentSessionTurnContentPartAdded(let value): try OpenAI.SessionEventAgentSessionTurnContentPartAdded.coder.json(value)
                case .sessionEventAgentSessionTurnContentPartDone(let value): try OpenAI.SessionEventAgentSessionTurnContentPartDone.coder.json(value)
                case .sessionEventAgentSessionTurnOutputTextDelta(let value): try OpenAI.SessionEventAgentSessionTurnOutputTextDelta.coder.json(value)
                case .sessionEventAgentSessionTurnOutputTextDone(let value): try OpenAI.SessionEventAgentSessionTurnOutputTextDone.coder.json(value)
                case .sessionEventAgentSessionTurnReasoningSummaryPartAdded(let value): try OpenAI.SessionEventAgentSessionTurnReasoningSummaryPartAdded.coder.json(value)
                case .sessionEventAgentSessionTurnReasoningSummaryPartDone(let value): try OpenAI.SessionEventAgentSessionTurnReasoningSummaryPartDone.coder.json(value)
                case .sessionEventAgentSessionTurnReasoningSummaryTextDelta(let value): try OpenAI.SessionEventAgentSessionTurnReasoningSummaryTextDelta.coder.json(value)
                case .sessionEventAgentSessionTurnReasoningSummaryTextDone(let value): try OpenAI.SessionEventAgentSessionTurnReasoningSummaryTextDone.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
