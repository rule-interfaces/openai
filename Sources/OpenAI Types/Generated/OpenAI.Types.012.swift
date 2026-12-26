public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI {
    public enum BetaResponseStreamEvent: Hashable, Sendable, JSON.Coded {
        indirect case betaResponseAudioDeltaEvent(OpenAI.BetaResponseAudioDeltaEvent)
        indirect case betaResponseAudioDoneEvent(OpenAI.BetaResponseAudioDoneEvent)
        indirect case betaResponseAudioTranscriptDeltaEvent(OpenAI.BetaResponseAudioTranscriptDeltaEvent)
        indirect case betaResponseAudioTranscriptDoneEvent(OpenAI.BetaResponseAudioTranscriptDoneEvent)
        indirect case betaResponseCodeInterpreterCallCodeDeltaEvent(OpenAI.BetaResponseCodeInterpreterCallCodeDeltaEvent)
        indirect case betaResponseCodeInterpreterCallCodeDoneEvent(OpenAI.BetaResponseCodeInterpreterCallCodeDoneEvent)
        indirect case betaResponseCodeInterpreterCallCompletedEvent(OpenAI.BetaResponseCodeInterpreterCallCompletedEvent)
        indirect case betaResponseCodeInterpreterCallInProgressEvent(OpenAI.BetaResponseCodeInterpreterCallInProgressEvent)
        indirect case betaResponseCodeInterpreterCallInterpretingEvent(OpenAI.BetaResponseCodeInterpreterCallInterpretingEvent)
        indirect case betaResponseCompactionCompactingStreamingEvent(OpenAI.BetaResponseCompactionCompactingStreamingEvent)
        indirect case betaResponseCompletedEvent(OpenAI.BetaResponseCompletedEvent)
        indirect case betaResponseContentPartAddedEvent(OpenAI.BetaResponseContentPartAddedEvent)
        indirect case betaResponseContentPartDoneEvent(OpenAI.BetaResponseContentPartDoneEvent)
        indirect case betaResponseCreatedEvent(OpenAI.BetaResponseCreatedEvent)
        indirect case betaResponseErrorEvent(OpenAI.BetaResponseErrorEvent)
        indirect case betaResponseFileSearchCallCompletedEvent(OpenAI.BetaResponseFileSearchCallCompletedEvent)
        indirect case betaResponseFileSearchCallInProgressEvent(OpenAI.BetaResponseFileSearchCallInProgressEvent)
        indirect case betaResponseFileSearchCallSearchingEvent(OpenAI.BetaResponseFileSearchCallSearchingEvent)
        indirect case betaResponseFunctionCallArgumentsDeltaEvent(OpenAI.BetaResponseFunctionCallArgumentsDeltaEvent)
        indirect case betaResponseFunctionCallArgumentsDoneEvent(OpenAI.BetaResponseFunctionCallArgumentsDoneEvent)
        indirect case betaResponseShellCallCommandAddedStreamingEvent(OpenAI.BetaResponseShellCallCommandAddedStreamingEvent)
        indirect case betaResponseShellCallCommandDeltaStreamingEvent(OpenAI.BetaResponseShellCallCommandDeltaStreamingEvent)
        indirect case betaResponseShellCallCommandDoneStreamingEvent(OpenAI.BetaResponseShellCallCommandDoneStreamingEvent)
        indirect case betaResponseShellCallOutputContentDeltaStreamingEvent(OpenAI.BetaResponseShellCallOutputContentDeltaStreamingEvent)
        indirect case betaResponseShellCallOutputContentDoneStreamingEvent(OpenAI.BetaResponseShellCallOutputContentDoneStreamingEvent)
        indirect case betaResponseInProgressEvent(OpenAI.BetaResponseInProgressEvent)
        indirect case betaResponseFailedEvent(OpenAI.BetaResponseFailedEvent)
        indirect case betaResponseIncompleteEvent(OpenAI.BetaResponseIncompleteEvent)
        indirect case betaResponseOutputItemAddedEvent(OpenAI.BetaResponseOutputItemAddedEvent)
        indirect case betaResponseOutputItemDoneEvent(OpenAI.BetaResponseOutputItemDoneEvent)
        indirect case betaResponseReasoningSummaryPartAddedEvent(OpenAI.BetaResponseReasoningSummaryPartAddedEvent)
        indirect case betaResponseReasoningSummaryPartDoneEvent(OpenAI.BetaResponseReasoningSummaryPartDoneEvent)
        indirect case betaResponseReasoningSummaryTextDeltaEvent(OpenAI.BetaResponseReasoningSummaryTextDeltaEvent)
        indirect case betaResponseReasoningSummaryTextDoneEvent(OpenAI.BetaResponseReasoningSummaryTextDoneEvent)
        indirect case betaResponseReasoningTextDeltaEvent(OpenAI.BetaResponseReasoningTextDeltaEvent)
        indirect case betaResponseReasoningTextDoneEvent(OpenAI.BetaResponseReasoningTextDoneEvent)
        indirect case betaResponseRefusalDeltaEvent(OpenAI.BetaResponseRefusalDeltaEvent)
        indirect case betaResponseRefusalDoneEvent(OpenAI.BetaResponseRefusalDoneEvent)
        indirect case betaResponseTextDeltaEvent(OpenAI.BetaResponseTextDeltaEvent)
        indirect case betaResponseTextDoneEvent(OpenAI.BetaResponseTextDoneEvent)
        indirect case betaResponseWebSearchCallCompletedEvent(OpenAI.BetaResponseWebSearchCallCompletedEvent)
        indirect case betaResponseWebSearchCallInProgressEvent(OpenAI.BetaResponseWebSearchCallInProgressEvent)
        indirect case betaResponseWebSearchCallSearchingEvent(OpenAI.BetaResponseWebSearchCallSearchingEvent)
        indirect case betaResponseImageGenCallCompletedEvent(OpenAI.BetaResponseImageGenCallCompletedEvent)
        indirect case betaResponseImageGenCallGeneratingEvent(OpenAI.BetaResponseImageGenCallGeneratingEvent)
        indirect case betaResponseImageGenCallInProgressEvent(OpenAI.BetaResponseImageGenCallInProgressEvent)
        indirect case betaResponseImageGenCallPartialImageEvent(OpenAI.BetaResponseImageGenCallPartialImageEvent)
        indirect case betaResponseMcpCallArgumentsDeltaEvent(OpenAI.BetaResponseMCPCallArgumentsDeltaEvent)
        indirect case betaResponseMcpCallArgumentsDoneEvent(OpenAI.BetaResponseMCPCallArgumentsDoneEvent)
        indirect case betaResponseMcpCallCompletedEvent(OpenAI.BetaResponseMCPCallCompletedEvent)
        indirect case betaResponseMcpCallFailedEvent(OpenAI.BetaResponseMCPCallFailedEvent)
        indirect case betaResponseMcpCallInProgressEvent(OpenAI.BetaResponseMCPCallInProgressEvent)
        indirect case betaResponseMcpListToolsCompletedEvent(OpenAI.BetaResponseMCPListToolsCompletedEvent)
        indirect case betaResponseMcpListToolsFailedEvent(OpenAI.BetaResponseMCPListToolsFailedEvent)
        indirect case betaResponseMcpListToolsInProgressEvent(OpenAI.BetaResponseMCPListToolsInProgressEvent)
        indirect case betaResponseOutputTextAnnotationAddedEvent(OpenAI.BetaResponseOutputTextAnnotationAddedEvent)
        indirect case betaResponseQueuedEvent(OpenAI.BetaResponseQueuedEvent)
        indirect case betaResponseCustomToolCallInputDeltaEvent(OpenAI.BetaResponseCustomToolCallInputDeltaEvent)
        indirect case betaResponseCustomToolCallInputDoneEvent(OpenAI.BetaResponseCustomToolCallInputDoneEvent)
        case other(JSON)
    }
}

extension OpenAI.BetaResponseStreamEvent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("response.output_text.delta") { return .betaResponseTextDeltaEvent(try OpenAI.BetaResponseTextDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.output_text.done") { return .betaResponseTextDoneEvent(try OpenAI.BetaResponseTextDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.content_part.added") {
                    return .betaResponseContentPartAddedEvent(try OpenAI.BetaResponseContentPartAddedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.content_part.done") {
                    return .betaResponseContentPartDoneEvent(try OpenAI.BetaResponseContentPartDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.shell_call_output_content.delta") {
                    return .betaResponseShellCallOutputContentDeltaStreamingEvent(try OpenAI.BetaResponseShellCallOutputContentDeltaStreamingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.shell_call_output_content.done") {
                    return .betaResponseShellCallOutputContentDoneStreamingEvent(try OpenAI.BetaResponseShellCallOutputContentDoneStreamingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_summary_part.added") {
                    return .betaResponseReasoningSummaryPartAddedEvent(try OpenAI.BetaResponseReasoningSummaryPartAddedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_summary_part.done") {
                    return .betaResponseReasoningSummaryPartDoneEvent(try OpenAI.BetaResponseReasoningSummaryPartDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_summary_text.delta") {
                    return .betaResponseReasoningSummaryTextDeltaEvent(try OpenAI.BetaResponseReasoningSummaryTextDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_summary_text.done") {
                    return .betaResponseReasoningSummaryTextDoneEvent(try OpenAI.BetaResponseReasoningSummaryTextDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_text.delta") {
                    return .betaResponseReasoningTextDeltaEvent(try OpenAI.BetaResponseReasoningTextDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_text.done") {
                    return .betaResponseReasoningTextDoneEvent(try OpenAI.BetaResponseReasoningTextDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.refusal.delta") { return .betaResponseRefusalDeltaEvent(try OpenAI.BetaResponseRefusalDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.refusal.done") { return .betaResponseRefusalDoneEvent(try OpenAI.BetaResponseRefusalDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.image_generation_call.partial_image") {
                    return .betaResponseImageGenCallPartialImageEvent(try OpenAI.BetaResponseImageGenCallPartialImageEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.output_text.annotation.added") {
                    return .betaResponseOutputTextAnnotationAddedEvent(try OpenAI.BetaResponseOutputTextAnnotationAddedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call_code.delta") {
                    return .betaResponseCodeInterpreterCallCodeDeltaEvent(try OpenAI.BetaResponseCodeInterpreterCallCodeDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call_code.done") {
                    return .betaResponseCodeInterpreterCallCodeDoneEvent(try OpenAI.BetaResponseCodeInterpreterCallCodeDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.function_call_arguments.delta") {
                    return .betaResponseFunctionCallArgumentsDeltaEvent(try OpenAI.BetaResponseFunctionCallArgumentsDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.function_call_arguments.done") {
                    return .betaResponseFunctionCallArgumentsDoneEvent(try OpenAI.BetaResponseFunctionCallArgumentsDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.shell_call_command.added") {
                    return .betaResponseShellCallCommandAddedStreamingEvent(try OpenAI.BetaResponseShellCallCommandAddedStreamingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.shell_call_command.delta") {
                    return .betaResponseShellCallCommandDeltaStreamingEvent(try OpenAI.BetaResponseShellCallCommandDeltaStreamingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.shell_call_command.done") {
                    return .betaResponseShellCallCommandDoneStreamingEvent(try OpenAI.BetaResponseShellCallCommandDoneStreamingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_call_arguments.delta") {
                    return .betaResponseMcpCallArgumentsDeltaEvent(try OpenAI.BetaResponseMCPCallArgumentsDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_call_arguments.done") {
                    return .betaResponseMcpCallArgumentsDoneEvent(try OpenAI.BetaResponseMCPCallArgumentsDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.custom_tool_call_input.delta") {
                    return .betaResponseCustomToolCallInputDeltaEvent(try OpenAI.BetaResponseCustomToolCallInputDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.custom_tool_call_input.done") {
                    return .betaResponseCustomToolCallInputDoneEvent(try OpenAI.BetaResponseCustomToolCallInputDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.audio.transcript.delta") {
                    return .betaResponseAudioTranscriptDeltaEvent(try OpenAI.BetaResponseAudioTranscriptDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call.completed") {
                    return .betaResponseCodeInterpreterCallCompletedEvent(try OpenAI.BetaResponseCodeInterpreterCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call.in_progress") {
                    return .betaResponseCodeInterpreterCallInProgressEvent(try OpenAI.BetaResponseCodeInterpreterCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call.interpreting") {
                    return .betaResponseCodeInterpreterCallInterpretingEvent(try OpenAI.BetaResponseCodeInterpreterCallInterpretingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.compaction.compacting") {
                    return .betaResponseCompactionCompactingStreamingEvent(try OpenAI.BetaResponseCompactionCompactingStreamingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.file_search_call.completed") {
                    return .betaResponseFileSearchCallCompletedEvent(try OpenAI.BetaResponseFileSearchCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.file_search_call.in_progress") {
                    return .betaResponseFileSearchCallInProgressEvent(try OpenAI.BetaResponseFileSearchCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.file_search_call.searching") {
                    return .betaResponseFileSearchCallSearchingEvent(try OpenAI.BetaResponseFileSearchCallSearchingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.output_item.added") {
                    return .betaResponseOutputItemAddedEvent(try OpenAI.BetaResponseOutputItemAddedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.output_item.done") {
                    return .betaResponseOutputItemDoneEvent(try OpenAI.BetaResponseOutputItemDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.web_search_call.completed") {
                    return .betaResponseWebSearchCallCompletedEvent(try OpenAI.BetaResponseWebSearchCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.web_search_call.in_progress") {
                    return .betaResponseWebSearchCallInProgressEvent(try OpenAI.BetaResponseWebSearchCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.web_search_call.searching") {
                    return .betaResponseWebSearchCallSearchingEvent(try OpenAI.BetaResponseWebSearchCallSearchingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.image_generation_call.completed") {
                    return .betaResponseImageGenCallCompletedEvent(try OpenAI.BetaResponseImageGenCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.image_generation_call.generating") {
                    return .betaResponseImageGenCallGeneratingEvent(try OpenAI.BetaResponseImageGenCallGeneratingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.image_generation_call.in_progress") {
                    return .betaResponseImageGenCallInProgressEvent(try OpenAI.BetaResponseImageGenCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_call.completed") {
                    return .betaResponseMcpCallCompletedEvent(try OpenAI.BetaResponseMCPCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_call.failed") { return .betaResponseMcpCallFailedEvent(try OpenAI.BetaResponseMCPCallFailedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.mcp_call.in_progress") {
                    return .betaResponseMcpCallInProgressEvent(try OpenAI.BetaResponseMCPCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_list_tools.completed") {
                    return .betaResponseMcpListToolsCompletedEvent(try OpenAI.BetaResponseMCPListToolsCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_list_tools.failed") {
                    return .betaResponseMcpListToolsFailedEvent(try OpenAI.BetaResponseMCPListToolsFailedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_list_tools.in_progress") {
                    return .betaResponseMcpListToolsInProgressEvent(try OpenAI.BetaResponseMCPListToolsInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.audio.delta") { return .betaResponseAudioDeltaEvent(try OpenAI.BetaResponseAudioDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.audio.done") { return .betaResponseAudioDoneEvent(try OpenAI.BetaResponseAudioDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.audio.transcript.done") {
                    return .betaResponseAudioTranscriptDoneEvent(try OpenAI.BetaResponseAudioTranscriptDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.completed") { return .betaResponseCompletedEvent(try OpenAI.BetaResponseCompletedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.created") { return .betaResponseCreatedEvent(try OpenAI.BetaResponseCreatedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("error") { return .betaResponseErrorEvent(try OpenAI.BetaResponseErrorEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.in_progress") { return .betaResponseInProgressEvent(try OpenAI.BetaResponseInProgressEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.failed") { return .betaResponseFailedEvent(try OpenAI.BetaResponseFailedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.incomplete") { return .betaResponseIncompleteEvent(try OpenAI.BetaResponseIncompleteEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.queued") { return .betaResponseQueuedEvent(try OpenAI.BetaResponseQueuedEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaResponseAudioDeltaEvent(let value): try OpenAI.BetaResponseAudioDeltaEvent.coder.json(value)
                case .betaResponseAudioDoneEvent(let value): try OpenAI.BetaResponseAudioDoneEvent.coder.json(value)
                case .betaResponseAudioTranscriptDeltaEvent(let value): try OpenAI.BetaResponseAudioTranscriptDeltaEvent.coder.json(value)
                case .betaResponseAudioTranscriptDoneEvent(let value): try OpenAI.BetaResponseAudioTranscriptDoneEvent.coder.json(value)
                case .betaResponseCodeInterpreterCallCodeDeltaEvent(let value): try OpenAI.BetaResponseCodeInterpreterCallCodeDeltaEvent.coder.json(value)
                case .betaResponseCodeInterpreterCallCodeDoneEvent(let value): try OpenAI.BetaResponseCodeInterpreterCallCodeDoneEvent.coder.json(value)
                case .betaResponseCodeInterpreterCallCompletedEvent(let value): try OpenAI.BetaResponseCodeInterpreterCallCompletedEvent.coder.json(value)
                case .betaResponseCodeInterpreterCallInProgressEvent(let value): try OpenAI.BetaResponseCodeInterpreterCallInProgressEvent.coder.json(value)
                case .betaResponseCodeInterpreterCallInterpretingEvent(let value): try OpenAI.BetaResponseCodeInterpreterCallInterpretingEvent.coder.json(value)
                case .betaResponseCompactionCompactingStreamingEvent(let value): try OpenAI.BetaResponseCompactionCompactingStreamingEvent.coder.json(value)
                case .betaResponseCompletedEvent(let value): try OpenAI.BetaResponseCompletedEvent.coder.json(value)
                case .betaResponseContentPartAddedEvent(let value): try OpenAI.BetaResponseContentPartAddedEvent.coder.json(value)
                case .betaResponseContentPartDoneEvent(let value): try OpenAI.BetaResponseContentPartDoneEvent.coder.json(value)
                case .betaResponseCreatedEvent(let value): try OpenAI.BetaResponseCreatedEvent.coder.json(value)
                case .betaResponseErrorEvent(let value): try OpenAI.BetaResponseErrorEvent.coder.json(value)
                case .betaResponseFileSearchCallCompletedEvent(let value): try OpenAI.BetaResponseFileSearchCallCompletedEvent.coder.json(value)
                case .betaResponseFileSearchCallInProgressEvent(let value): try OpenAI.BetaResponseFileSearchCallInProgressEvent.coder.json(value)
                case .betaResponseFileSearchCallSearchingEvent(let value): try OpenAI.BetaResponseFileSearchCallSearchingEvent.coder.json(value)
                case .betaResponseFunctionCallArgumentsDeltaEvent(let value): try OpenAI.BetaResponseFunctionCallArgumentsDeltaEvent.coder.json(value)
                case .betaResponseFunctionCallArgumentsDoneEvent(let value): try OpenAI.BetaResponseFunctionCallArgumentsDoneEvent.coder.json(value)
                case .betaResponseShellCallCommandAddedStreamingEvent(let value): try OpenAI.BetaResponseShellCallCommandAddedStreamingEvent.coder.json(value)
                case .betaResponseShellCallCommandDeltaStreamingEvent(let value): try OpenAI.BetaResponseShellCallCommandDeltaStreamingEvent.coder.json(value)
                case .betaResponseShellCallCommandDoneStreamingEvent(let value): try OpenAI.BetaResponseShellCallCommandDoneStreamingEvent.coder.json(value)
                case .betaResponseShellCallOutputContentDeltaStreamingEvent(let value): try OpenAI.BetaResponseShellCallOutputContentDeltaStreamingEvent.coder.json(value)
                case .betaResponseShellCallOutputContentDoneStreamingEvent(let value): try OpenAI.BetaResponseShellCallOutputContentDoneStreamingEvent.coder.json(value)
                case .betaResponseInProgressEvent(let value): try OpenAI.BetaResponseInProgressEvent.coder.json(value)
                case .betaResponseFailedEvent(let value): try OpenAI.BetaResponseFailedEvent.coder.json(value)
                case .betaResponseIncompleteEvent(let value): try OpenAI.BetaResponseIncompleteEvent.coder.json(value)
                case .betaResponseOutputItemAddedEvent(let value): try OpenAI.BetaResponseOutputItemAddedEvent.coder.json(value)
                case .betaResponseOutputItemDoneEvent(let value): try OpenAI.BetaResponseOutputItemDoneEvent.coder.json(value)
                case .betaResponseReasoningSummaryPartAddedEvent(let value): try OpenAI.BetaResponseReasoningSummaryPartAddedEvent.coder.json(value)
                case .betaResponseReasoningSummaryPartDoneEvent(let value): try OpenAI.BetaResponseReasoningSummaryPartDoneEvent.coder.json(value)
                case .betaResponseReasoningSummaryTextDeltaEvent(let value): try OpenAI.BetaResponseReasoningSummaryTextDeltaEvent.coder.json(value)
                case .betaResponseReasoningSummaryTextDoneEvent(let value): try OpenAI.BetaResponseReasoningSummaryTextDoneEvent.coder.json(value)
                case .betaResponseReasoningTextDeltaEvent(let value): try OpenAI.BetaResponseReasoningTextDeltaEvent.coder.json(value)
                case .betaResponseReasoningTextDoneEvent(let value): try OpenAI.BetaResponseReasoningTextDoneEvent.coder.json(value)
                case .betaResponseRefusalDeltaEvent(let value): try OpenAI.BetaResponseRefusalDeltaEvent.coder.json(value)
                case .betaResponseRefusalDoneEvent(let value): try OpenAI.BetaResponseRefusalDoneEvent.coder.json(value)
                case .betaResponseTextDeltaEvent(let value): try OpenAI.BetaResponseTextDeltaEvent.coder.json(value)
                case .betaResponseTextDoneEvent(let value): try OpenAI.BetaResponseTextDoneEvent.coder.json(value)
                case .betaResponseWebSearchCallCompletedEvent(let value): try OpenAI.BetaResponseWebSearchCallCompletedEvent.coder.json(value)
                case .betaResponseWebSearchCallInProgressEvent(let value): try OpenAI.BetaResponseWebSearchCallInProgressEvent.coder.json(value)
                case .betaResponseWebSearchCallSearchingEvent(let value): try OpenAI.BetaResponseWebSearchCallSearchingEvent.coder.json(value)
                case .betaResponseImageGenCallCompletedEvent(let value): try OpenAI.BetaResponseImageGenCallCompletedEvent.coder.json(value)
                case .betaResponseImageGenCallGeneratingEvent(let value): try OpenAI.BetaResponseImageGenCallGeneratingEvent.coder.json(value)
                case .betaResponseImageGenCallInProgressEvent(let value): try OpenAI.BetaResponseImageGenCallInProgressEvent.coder.json(value)
                case .betaResponseImageGenCallPartialImageEvent(let value): try OpenAI.BetaResponseImageGenCallPartialImageEvent.coder.json(value)
                case .betaResponseMcpCallArgumentsDeltaEvent(let value): try OpenAI.BetaResponseMCPCallArgumentsDeltaEvent.coder.json(value)
                case .betaResponseMcpCallArgumentsDoneEvent(let value): try OpenAI.BetaResponseMCPCallArgumentsDoneEvent.coder.json(value)
                case .betaResponseMcpCallCompletedEvent(let value): try OpenAI.BetaResponseMCPCallCompletedEvent.coder.json(value)
                case .betaResponseMcpCallFailedEvent(let value): try OpenAI.BetaResponseMCPCallFailedEvent.coder.json(value)
                case .betaResponseMcpCallInProgressEvent(let value): try OpenAI.BetaResponseMCPCallInProgressEvent.coder.json(value)
                case .betaResponseMcpListToolsCompletedEvent(let value): try OpenAI.BetaResponseMCPListToolsCompletedEvent.coder.json(value)
                case .betaResponseMcpListToolsFailedEvent(let value): try OpenAI.BetaResponseMCPListToolsFailedEvent.coder.json(value)
                case .betaResponseMcpListToolsInProgressEvent(let value): try OpenAI.BetaResponseMCPListToolsInProgressEvent.coder.json(value)
                case .betaResponseOutputTextAnnotationAddedEvent(let value): try OpenAI.BetaResponseOutputTextAnnotationAddedEvent.coder.json(value)
                case .betaResponseQueuedEvent(let value): try OpenAI.BetaResponseQueuedEvent.coder.json(value)
                case .betaResponseCustomToolCallInputDeltaEvent(let value): try OpenAI.BetaResponseCustomToolCallInputDeltaEvent.coder.json(value)
                case .betaResponseCustomToolCallInputDoneEvent(let value): try OpenAI.BetaResponseCustomToolCallInputDoneEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
