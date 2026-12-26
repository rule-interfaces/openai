public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4
public import OpenAI_Types_5

extension OpenAI {
    public enum ResponseStreamEvent: Hashable, Sendable, JSON.Coded {
        indirect case responseAudioDeltaEvent(OpenAI.ResponseAudioDeltaEvent)
        indirect case responseAudioDoneEvent(OpenAI.ResponseAudioDoneEvent)
        indirect case responseAudioTranscriptDeltaEvent(OpenAI.ResponseAudioTranscriptDeltaEvent)
        indirect case responseAudioTranscriptDoneEvent(OpenAI.ResponseAudioTranscriptDoneEvent)
        indirect case responseCodeInterpreterCallCodeDeltaEvent(OpenAI.ResponseCodeInterpreterCallCodeDeltaEvent)
        indirect case responseCodeInterpreterCallCodeDoneEvent(OpenAI.ResponseCodeInterpreterCallCodeDoneEvent)
        indirect case responseCodeInterpreterCallCompletedEvent(OpenAI.ResponseCodeInterpreterCallCompletedEvent)
        indirect case responseCodeInterpreterCallInProgressEvent(OpenAI.ResponseCodeInterpreterCallInProgressEvent)
        indirect case responseCodeInterpreterCallInterpretingEvent(OpenAI.ResponseCodeInterpreterCallInterpretingEvent)
        indirect case responseCompactionCompactingStreamingEvent(OpenAI.ResponseCompactionCompactingStreamingEvent)
        indirect case responseCompletedEvent(OpenAI.ResponseCompletedEvent)
        indirect case responseContentPartAddedEvent(OpenAI.ResponseContentPartAddedEvent)
        indirect case responseContentPartDoneEvent(OpenAI.ResponseContentPartDoneEvent)
        indirect case responseCreatedEvent(OpenAI.ResponseCreatedEvent)
        indirect case responseErrorEvent(OpenAI.ResponseErrorEvent)
        indirect case responseFileSearchCallCompletedEvent(OpenAI.ResponseFileSearchCallCompletedEvent)
        indirect case responseFileSearchCallInProgressEvent(OpenAI.ResponseFileSearchCallInProgressEvent)
        indirect case responseFileSearchCallSearchingEvent(OpenAI.ResponseFileSearchCallSearchingEvent)
        indirect case responseFunctionCallArgumentsDeltaEvent(OpenAI.ResponseFunctionCallArgumentsDeltaEvent)
        indirect case responseFunctionCallArgumentsDoneEvent(OpenAI.ResponseFunctionCallArgumentsDoneEvent)
        indirect case responseShellCallCommandAddedStreamingEvent(OpenAI.ResponseShellCallCommandAddedStreamingEvent)
        indirect case responseShellCallCommandDeltaStreamingEvent(OpenAI.ResponseShellCallCommandDeltaStreamingEvent)
        indirect case responseShellCallCommandDoneStreamingEvent(OpenAI.ResponseShellCallCommandDoneStreamingEvent)
        indirect case responseShellCallOutputContentDeltaStreamingEvent(OpenAI.ResponseShellCallOutputContentDeltaStreamingEvent)
        indirect case responseShellCallOutputContentDoneStreamingEvent(OpenAI.ResponseShellCallOutputContentDoneStreamingEvent)
        indirect case responseInProgressEvent(OpenAI.ResponseInProgressEvent)
        indirect case responseFailedEvent(OpenAI.ResponseFailedEvent)
        indirect case responseIncompleteEvent(OpenAI.ResponseIncompleteEvent)
        indirect case responseOutputItemAddedEvent(OpenAI.ResponseOutputItemAddedEvent)
        indirect case responseOutputItemDoneEvent(OpenAI.ResponseOutputItemDoneEvent)
        indirect case responseReasoningSummaryPartAddedEvent(OpenAI.ResponseReasoningSummaryPartAddedEvent)
        indirect case responseReasoningSummaryPartDoneEvent(OpenAI.ResponseReasoningSummaryPartDoneEvent)
        indirect case responseReasoningSummaryTextDeltaEvent(OpenAI.ResponseReasoningSummaryTextDeltaEvent)
        indirect case responseReasoningSummaryTextDoneEvent(OpenAI.ResponseReasoningSummaryTextDoneEvent)
        indirect case responseReasoningTextDeltaEvent(OpenAI.ResponseReasoningTextDeltaEvent)
        indirect case responseReasoningTextDoneEvent(OpenAI.ResponseReasoningTextDoneEvent)
        indirect case responseRefusalDeltaEvent(OpenAI.ResponseRefusalDeltaEvent)
        indirect case responseRefusalDoneEvent(OpenAI.ResponseRefusalDoneEvent)
        indirect case responseTextDeltaEvent(OpenAI.ResponseTextDeltaEvent)
        indirect case responseTextDoneEvent(OpenAI.ResponseTextDoneEvent)
        indirect case responseWebSearchCallCompletedEvent(OpenAI.ResponseWebSearchCallCompletedEvent)
        indirect case responseWebSearchCallInProgressEvent(OpenAI.ResponseWebSearchCallInProgressEvent)
        indirect case responseWebSearchCallSearchingEvent(OpenAI.ResponseWebSearchCallSearchingEvent)
        indirect case responseImageGenCallCompletedEvent(OpenAI.ResponseImageGenCallCompletedEvent)
        indirect case responseImageGenCallGeneratingEvent(OpenAI.ResponseImageGenCallGeneratingEvent)
        indirect case responseImageGenCallInProgressEvent(OpenAI.ResponseImageGenCallInProgressEvent)
        indirect case responseImageGenCallPartialImageEvent(OpenAI.ResponseImageGenCallPartialImageEvent)
        indirect case responseMcpCallArgumentsDeltaEvent(OpenAI.ResponseMCPCallArgumentsDeltaEvent)
        indirect case responseMcpCallArgumentsDoneEvent(OpenAI.ResponseMCPCallArgumentsDoneEvent)
        indirect case responseMcpCallCompletedEvent(OpenAI.ResponseMCPCallCompletedEvent)
        indirect case responseMcpCallFailedEvent(OpenAI.ResponseMCPCallFailedEvent)
        indirect case responseMcpCallInProgressEvent(OpenAI.ResponseMCPCallInProgressEvent)
        indirect case responseMcpListToolsCompletedEvent(OpenAI.ResponseMCPListToolsCompletedEvent)
        indirect case responseMcpListToolsFailedEvent(OpenAI.ResponseMCPListToolsFailedEvent)
        indirect case responseMcpListToolsInProgressEvent(OpenAI.ResponseMCPListToolsInProgressEvent)
        indirect case responseOutputTextAnnotationAddedEvent(OpenAI.ResponseOutputTextAnnotationAddedEvent)
        indirect case responseQueuedEvent(OpenAI.ResponseQueuedEvent)
        indirect case responseCustomToolCallInputDeltaEvent(OpenAI.ResponseCustomToolCallInputDeltaEvent)
        indirect case responseCustomToolCallInputDoneEvent(OpenAI.ResponseCustomToolCallInputDoneEvent)
        case other(JSON)
    }
}

extension OpenAI.ResponseStreamEvent {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("response.output_text.delta") { return .responseTextDeltaEvent(try OpenAI.ResponseTextDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.output_text.done") { return .responseTextDoneEvent(try OpenAI.ResponseTextDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.content_part.added") { return .responseContentPartAddedEvent(try OpenAI.ResponseContentPartAddedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.content_part.done") { return .responseContentPartDoneEvent(try OpenAI.ResponseContentPartDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.shell_call_output_content.delta") {
                    return .responseShellCallOutputContentDeltaStreamingEvent(try OpenAI.ResponseShellCallOutputContentDeltaStreamingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.shell_call_output_content.done") {
                    return .responseShellCallOutputContentDoneStreamingEvent(try OpenAI.ResponseShellCallOutputContentDoneStreamingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_summary_part.added") {
                    return .responseReasoningSummaryPartAddedEvent(try OpenAI.ResponseReasoningSummaryPartAddedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_summary_part.done") {
                    return .responseReasoningSummaryPartDoneEvent(try OpenAI.ResponseReasoningSummaryPartDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_summary_text.delta") {
                    return .responseReasoningSummaryTextDeltaEvent(try OpenAI.ResponseReasoningSummaryTextDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_summary_text.done") {
                    return .responseReasoningSummaryTextDoneEvent(try OpenAI.ResponseReasoningSummaryTextDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_text.delta") {
                    return .responseReasoningTextDeltaEvent(try OpenAI.ResponseReasoningTextDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.reasoning_text.done") {
                    return .responseReasoningTextDoneEvent(try OpenAI.ResponseReasoningTextDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.refusal.delta") { return .responseRefusalDeltaEvent(try OpenAI.ResponseRefusalDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.refusal.done") { return .responseRefusalDoneEvent(try OpenAI.ResponseRefusalDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.image_generation_call.partial_image") {
                    return .responseImageGenCallPartialImageEvent(try OpenAI.ResponseImageGenCallPartialImageEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.output_text.annotation.added") {
                    return .responseOutputTextAnnotationAddedEvent(try OpenAI.ResponseOutputTextAnnotationAddedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call_code.delta") {
                    return .responseCodeInterpreterCallCodeDeltaEvent(try OpenAI.ResponseCodeInterpreterCallCodeDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call_code.done") {
                    return .responseCodeInterpreterCallCodeDoneEvent(try OpenAI.ResponseCodeInterpreterCallCodeDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.function_call_arguments.delta") {
                    return .responseFunctionCallArgumentsDeltaEvent(try OpenAI.ResponseFunctionCallArgumentsDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.function_call_arguments.done") {
                    return .responseFunctionCallArgumentsDoneEvent(try OpenAI.ResponseFunctionCallArgumentsDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.shell_call_command.added") {
                    return .responseShellCallCommandAddedStreamingEvent(try OpenAI.ResponseShellCallCommandAddedStreamingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.shell_call_command.delta") {
                    return .responseShellCallCommandDeltaStreamingEvent(try OpenAI.ResponseShellCallCommandDeltaStreamingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.shell_call_command.done") {
                    return .responseShellCallCommandDoneStreamingEvent(try OpenAI.ResponseShellCallCommandDoneStreamingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_call_arguments.delta") {
                    return .responseMcpCallArgumentsDeltaEvent(try OpenAI.ResponseMCPCallArgumentsDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_call_arguments.done") {
                    return .responseMcpCallArgumentsDoneEvent(try OpenAI.ResponseMCPCallArgumentsDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.custom_tool_call_input.delta") {
                    return .responseCustomToolCallInputDeltaEvent(try OpenAI.ResponseCustomToolCallInputDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.custom_tool_call_input.done") {
                    return .responseCustomToolCallInputDoneEvent(try OpenAI.ResponseCustomToolCallInputDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.audio.transcript.delta") {
                    return .responseAudioTranscriptDeltaEvent(try OpenAI.ResponseAudioTranscriptDeltaEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call.completed") {
                    return .responseCodeInterpreterCallCompletedEvent(try OpenAI.ResponseCodeInterpreterCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call.in_progress") {
                    return .responseCodeInterpreterCallInProgressEvent(try OpenAI.ResponseCodeInterpreterCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.code_interpreter_call.interpreting") {
                    return .responseCodeInterpreterCallInterpretingEvent(try OpenAI.ResponseCodeInterpreterCallInterpretingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.compaction.compacting") {
                    return .responseCompactionCompactingStreamingEvent(try OpenAI.ResponseCompactionCompactingStreamingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.file_search_call.completed") {
                    return .responseFileSearchCallCompletedEvent(try OpenAI.ResponseFileSearchCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.file_search_call.in_progress") {
                    return .responseFileSearchCallInProgressEvent(try OpenAI.ResponseFileSearchCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.file_search_call.searching") {
                    return .responseFileSearchCallSearchingEvent(try OpenAI.ResponseFileSearchCallSearchingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.output_item.added") { return .responseOutputItemAddedEvent(try OpenAI.ResponseOutputItemAddedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.output_item.done") { return .responseOutputItemDoneEvent(try OpenAI.ResponseOutputItemDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.web_search_call.completed") {
                    return .responseWebSearchCallCompletedEvent(try OpenAI.ResponseWebSearchCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.web_search_call.in_progress") {
                    return .responseWebSearchCallInProgressEvent(try OpenAI.ResponseWebSearchCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.web_search_call.searching") {
                    return .responseWebSearchCallSearchingEvent(try OpenAI.ResponseWebSearchCallSearchingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.image_generation_call.completed") {
                    return .responseImageGenCallCompletedEvent(try OpenAI.ResponseImageGenCallCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.image_generation_call.generating") {
                    return .responseImageGenCallGeneratingEvent(try OpenAI.ResponseImageGenCallGeneratingEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.image_generation_call.in_progress") {
                    return .responseImageGenCallInProgressEvent(try OpenAI.ResponseImageGenCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_call.completed") { return .responseMcpCallCompletedEvent(try OpenAI.ResponseMCPCallCompletedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.mcp_call.failed") { return .responseMcpCallFailedEvent(try OpenAI.ResponseMCPCallFailedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.mcp_call.in_progress") {
                    return .responseMcpCallInProgressEvent(try OpenAI.ResponseMCPCallInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_list_tools.completed") {
                    return .responseMcpListToolsCompletedEvent(try OpenAI.ResponseMCPListToolsCompletedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_list_tools.failed") {
                    return .responseMcpListToolsFailedEvent(try OpenAI.ResponseMCPListToolsFailedEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.mcp_list_tools.in_progress") {
                    return .responseMcpListToolsInProgressEvent(try OpenAI.ResponseMCPListToolsInProgressEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.audio.delta") { return .responseAudioDeltaEvent(try OpenAI.ResponseAudioDeltaEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.audio.done") { return .responseAudioDoneEvent(try OpenAI.ResponseAudioDoneEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.audio.transcript.done") {
                    return .responseAudioTranscriptDoneEvent(try OpenAI.ResponseAudioTranscriptDoneEvent.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("response.completed") { return .responseCompletedEvent(try OpenAI.ResponseCompletedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.created") { return .responseCreatedEvent(try OpenAI.ResponseCreatedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("error") { return .responseErrorEvent(try OpenAI.ResponseErrorEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.in_progress") { return .responseInProgressEvent(try OpenAI.ResponseInProgressEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.failed") { return .responseFailedEvent(try OpenAI.ResponseFailedEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.incomplete") { return .responseIncompleteEvent(try OpenAI.ResponseIncompleteEvent.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("response.queued") { return .responseQueuedEvent(try OpenAI.ResponseQueuedEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .responseAudioDeltaEvent(let value): try OpenAI.ResponseAudioDeltaEvent.coder.json(value)
                case .responseAudioDoneEvent(let value): try OpenAI.ResponseAudioDoneEvent.coder.json(value)
                case .responseAudioTranscriptDeltaEvent(let value): try OpenAI.ResponseAudioTranscriptDeltaEvent.coder.json(value)
                case .responseAudioTranscriptDoneEvent(let value): try OpenAI.ResponseAudioTranscriptDoneEvent.coder.json(value)
                case .responseCodeInterpreterCallCodeDeltaEvent(let value): try OpenAI.ResponseCodeInterpreterCallCodeDeltaEvent.coder.json(value)
                case .responseCodeInterpreterCallCodeDoneEvent(let value): try OpenAI.ResponseCodeInterpreterCallCodeDoneEvent.coder.json(value)
                case .responseCodeInterpreterCallCompletedEvent(let value): try OpenAI.ResponseCodeInterpreterCallCompletedEvent.coder.json(value)
                case .responseCodeInterpreterCallInProgressEvent(let value): try OpenAI.ResponseCodeInterpreterCallInProgressEvent.coder.json(value)
                case .responseCodeInterpreterCallInterpretingEvent(let value): try OpenAI.ResponseCodeInterpreterCallInterpretingEvent.coder.json(value)
                case .responseCompactionCompactingStreamingEvent(let value): try OpenAI.ResponseCompactionCompactingStreamingEvent.coder.json(value)
                case .responseCompletedEvent(let value): try OpenAI.ResponseCompletedEvent.coder.json(value)
                case .responseContentPartAddedEvent(let value): try OpenAI.ResponseContentPartAddedEvent.coder.json(value)
                case .responseContentPartDoneEvent(let value): try OpenAI.ResponseContentPartDoneEvent.coder.json(value)
                case .responseCreatedEvent(let value): try OpenAI.ResponseCreatedEvent.coder.json(value)
                case .responseErrorEvent(let value): try OpenAI.ResponseErrorEvent.coder.json(value)
                case .responseFileSearchCallCompletedEvent(let value): try OpenAI.ResponseFileSearchCallCompletedEvent.coder.json(value)
                case .responseFileSearchCallInProgressEvent(let value): try OpenAI.ResponseFileSearchCallInProgressEvent.coder.json(value)
                case .responseFileSearchCallSearchingEvent(let value): try OpenAI.ResponseFileSearchCallSearchingEvent.coder.json(value)
                case .responseFunctionCallArgumentsDeltaEvent(let value): try OpenAI.ResponseFunctionCallArgumentsDeltaEvent.coder.json(value)
                case .responseFunctionCallArgumentsDoneEvent(let value): try OpenAI.ResponseFunctionCallArgumentsDoneEvent.coder.json(value)
                case .responseShellCallCommandAddedStreamingEvent(let value): try OpenAI.ResponseShellCallCommandAddedStreamingEvent.coder.json(value)
                case .responseShellCallCommandDeltaStreamingEvent(let value): try OpenAI.ResponseShellCallCommandDeltaStreamingEvent.coder.json(value)
                case .responseShellCallCommandDoneStreamingEvent(let value): try OpenAI.ResponseShellCallCommandDoneStreamingEvent.coder.json(value)
                case .responseShellCallOutputContentDeltaStreamingEvent(let value): try OpenAI.ResponseShellCallOutputContentDeltaStreamingEvent.coder.json(value)
                case .responseShellCallOutputContentDoneStreamingEvent(let value): try OpenAI.ResponseShellCallOutputContentDoneStreamingEvent.coder.json(value)
                case .responseInProgressEvent(let value): try OpenAI.ResponseInProgressEvent.coder.json(value)
                case .responseFailedEvent(let value): try OpenAI.ResponseFailedEvent.coder.json(value)
                case .responseIncompleteEvent(let value): try OpenAI.ResponseIncompleteEvent.coder.json(value)
                case .responseOutputItemAddedEvent(let value): try OpenAI.ResponseOutputItemAddedEvent.coder.json(value)
                case .responseOutputItemDoneEvent(let value): try OpenAI.ResponseOutputItemDoneEvent.coder.json(value)
                case .responseReasoningSummaryPartAddedEvent(let value): try OpenAI.ResponseReasoningSummaryPartAddedEvent.coder.json(value)
                case .responseReasoningSummaryPartDoneEvent(let value): try OpenAI.ResponseReasoningSummaryPartDoneEvent.coder.json(value)
                case .responseReasoningSummaryTextDeltaEvent(let value): try OpenAI.ResponseReasoningSummaryTextDeltaEvent.coder.json(value)
                case .responseReasoningSummaryTextDoneEvent(let value): try OpenAI.ResponseReasoningSummaryTextDoneEvent.coder.json(value)
                case .responseReasoningTextDeltaEvent(let value): try OpenAI.ResponseReasoningTextDeltaEvent.coder.json(value)
                case .responseReasoningTextDoneEvent(let value): try OpenAI.ResponseReasoningTextDoneEvent.coder.json(value)
                case .responseRefusalDeltaEvent(let value): try OpenAI.ResponseRefusalDeltaEvent.coder.json(value)
                case .responseRefusalDoneEvent(let value): try OpenAI.ResponseRefusalDoneEvent.coder.json(value)
                case .responseTextDeltaEvent(let value): try OpenAI.ResponseTextDeltaEvent.coder.json(value)
                case .responseTextDoneEvent(let value): try OpenAI.ResponseTextDoneEvent.coder.json(value)
                case .responseWebSearchCallCompletedEvent(let value): try OpenAI.ResponseWebSearchCallCompletedEvent.coder.json(value)
                case .responseWebSearchCallInProgressEvent(let value): try OpenAI.ResponseWebSearchCallInProgressEvent.coder.json(value)
                case .responseWebSearchCallSearchingEvent(let value): try OpenAI.ResponseWebSearchCallSearchingEvent.coder.json(value)
                case .responseImageGenCallCompletedEvent(let value): try OpenAI.ResponseImageGenCallCompletedEvent.coder.json(value)
                case .responseImageGenCallGeneratingEvent(let value): try OpenAI.ResponseImageGenCallGeneratingEvent.coder.json(value)
                case .responseImageGenCallInProgressEvent(let value): try OpenAI.ResponseImageGenCallInProgressEvent.coder.json(value)
                case .responseImageGenCallPartialImageEvent(let value): try OpenAI.ResponseImageGenCallPartialImageEvent.coder.json(value)
                case .responseMcpCallArgumentsDeltaEvent(let value): try OpenAI.ResponseMCPCallArgumentsDeltaEvent.coder.json(value)
                case .responseMcpCallArgumentsDoneEvent(let value): try OpenAI.ResponseMCPCallArgumentsDoneEvent.coder.json(value)
                case .responseMcpCallCompletedEvent(let value): try OpenAI.ResponseMCPCallCompletedEvent.coder.json(value)
                case .responseMcpCallFailedEvent(let value): try OpenAI.ResponseMCPCallFailedEvent.coder.json(value)
                case .responseMcpCallInProgressEvent(let value): try OpenAI.ResponseMCPCallInProgressEvent.coder.json(value)
                case .responseMcpListToolsCompletedEvent(let value): try OpenAI.ResponseMCPListToolsCompletedEvent.coder.json(value)
                case .responseMcpListToolsFailedEvent(let value): try OpenAI.ResponseMCPListToolsFailedEvent.coder.json(value)
                case .responseMcpListToolsInProgressEvent(let value): try OpenAI.ResponseMCPListToolsInProgressEvent.coder.json(value)
                case .responseOutputTextAnnotationAddedEvent(let value): try OpenAI.ResponseOutputTextAnnotationAddedEvent.coder.json(value)
                case .responseQueuedEvent(let value): try OpenAI.ResponseQueuedEvent.coder.json(value)
                case .responseCustomToolCallInputDeltaEvent(let value): try OpenAI.ResponseCustomToolCallInputDeltaEvent.coder.json(value)
                case .responseCustomToolCallInputDoneEvent(let value): try OpenAI.ResponseCustomToolCallInputDoneEvent.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
