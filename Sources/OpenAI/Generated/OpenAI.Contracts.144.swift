public import OpenAI_Contracts_3
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI.Path.Realtime {
    public struct Call: Sendable {
        package let contract: OpenAIContracts.API
        package let callId: String
    }
}

extension OpenAI.Path.Realtime {
    public func call(_ callId: String) -> OpenAI.Path.Realtime.Call { .init(contract: contract, callId: callId) }
}

extension OpenAI.Path.Realtime.Call {
    public func accept(
        outputModalities: [OpenAIContracts3.Realtime.Calls.Request.Accept.OutputModalities]? = nil,
        model: OpenAIContracts3.Realtime.Calls.Request.Accept.Model? = nil,
        instructions: String? = nil,
        audio: OpenAIContracts3.Realtime.Calls.Request.Accept.Audio? = nil,
        include: [String]? = nil,
        tracing: OpenAIContracts3.Realtime.Calls.Request.Accept.Tracing? = nil,
        tools: [OpenAIContracts3.Realtime.Calls.Request.Accept.Tools]? = nil,
        toolChoice: OpenAIContracts3.Realtime.Calls.Request.Accept.ToolChoice? = nil,
        parallelToolCalls: Bool? = nil,
        reasoning: OpenAI.RealtimeReasoning? = nil,
        maxOutputTokens: OpenAIContracts3.Realtime.Calls.Request.Accept.MaxOutputTokens? = nil,
        truncation: OpenAI.RealtimeTruncation? = nil,
        prompt: OpenAIContracts3.Realtime.Calls.Request.Accept.Prompt? = nil
    ) async throws(OpenAI.Failure) {
        try await self.contract.realtime.calls.accept(
            callId: self.callId,
            OpenAIContracts3.Realtime.Calls.Request.Accept(
                outputModalities: outputModalities,
                model: model,
                instructions: instructions,
                audio: audio,
                include: include,
                tracing: tracing,
                tools: tools,
                toolChoice: toolChoice,
                parallelToolCalls: parallelToolCalls,
                reasoning: reasoning,
                maxOutputTokens: maxOutputTokens,
                truncation: truncation,
                prompt: prompt
            )
        )
    }

    public func hangup() async throws(OpenAI.Failure) { try await self.contract.realtime.calls.hangup(callId: self.callId) }

    public func refer(targetUri: String) async throws(OpenAI.Failure) {
        try await self.contract.realtime.calls.refer(callId: self.callId, OpenAIContracts3.Realtime.Calls.Request.Refer(targetUri: targetUri))
    }

    public func reject(statusCode: Int64? = nil) async throws(OpenAI.Failure) {
        try await self.contract.realtime.calls.reject(callId: self.callId, OpenAIContracts3.Realtime.Calls.Request.Reject(statusCode: statusCode))
    }
}
