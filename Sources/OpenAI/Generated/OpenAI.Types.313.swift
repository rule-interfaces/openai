public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiAgentConfigResource: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var maxConcurrentSubagents: Int64?

        public init(enabled: Bool, maxConcurrentSubagents: Int64? = nil) {
            self.enabled = enabled
            self.maxConcurrentSubagents = maxConcurrentSubagents
        }
    }
}

extension OpenAI {
    public enum AgentToolConfigParam: Hashable, Sendable, JSON.Coded {
        indirect case agentToolConfigParamFunction(OpenAI.AgentToolConfigParamFunction)
        indirect case agentToolConfigParamToolSearch(OpenAI.AgentToolConfigParamToolSearch)
        indirect case agentToolConfigParamProgrammaticToolCalling(OpenAI.AgentToolConfigParamProgrammaticToolCalling)
        indirect case agentToolConfigParamMcp(OpenAI.AgentToolConfigParamMcp)
        indirect case agentToolConfigParamWebSearch(OpenAI.AgentToolConfigParamWebSearch)
        indirect case agentToolConfigParamComputerUse(OpenAI.AgentToolConfigParamComputerUse)
        indirect case agentToolConfigParamAutomations(OpenAI.AgentToolConfigParamAutomations)
        indirect case agentToolConfigParamMemory(OpenAI.AgentToolConfigParamMemory)
        indirect case agentToolConfigParamHistory(OpenAI.AgentToolConfigParamHistory)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function") { return .agentToolConfigParamFunction(try OpenAI.AgentToolConfigParamFunction.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp") { return .agentToolConfigParamMcp(try OpenAI.AgentToolConfigParamMcp.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("tool_search") { return .agentToolConfigParamToolSearch(try OpenAI.AgentToolConfigParamToolSearch.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("programmatic_tool_calling") {
                        return .agentToolConfigParamProgrammaticToolCalling(try OpenAI.AgentToolConfigParamProgrammaticToolCalling.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("web_search") { return .agentToolConfigParamWebSearch(try OpenAI.AgentToolConfigParamWebSearch.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("computer_use") { return .agentToolConfigParamComputerUse(try OpenAI.AgentToolConfigParamComputerUse.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("automations") { return .agentToolConfigParamAutomations(try OpenAI.AgentToolConfigParamAutomations.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("memory") { return .agentToolConfigParamMemory(try OpenAI.AgentToolConfigParamMemory.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("history") { return .agentToolConfigParamHistory(try OpenAI.AgentToolConfigParamHistory.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .agentToolConfigParamFunction(let value): try OpenAI.AgentToolConfigParamFunction.coder.json(value)
                    case .agentToolConfigParamToolSearch(let value): try OpenAI.AgentToolConfigParamToolSearch.coder.json(value)
                    case .agentToolConfigParamProgrammaticToolCalling(let value): try OpenAI.AgentToolConfigParamProgrammaticToolCalling.coder.json(value)
                    case .agentToolConfigParamMcp(let value): try OpenAI.AgentToolConfigParamMcp.coder.json(value)
                    case .agentToolConfigParamWebSearch(let value): try OpenAI.AgentToolConfigParamWebSearch.coder.json(value)
                    case .agentToolConfigParamComputerUse(let value): try OpenAI.AgentToolConfigParamComputerUse.coder.json(value)
                    case .agentToolConfigParamAutomations(let value): try OpenAI.AgentToolConfigParamAutomations.coder.json(value)
                    case .agentToolConfigParamMemory(let value): try OpenAI.AgentToolConfigParamMemory.coder.json(value)
                    case .agentToolConfigParamHistory(let value): try OpenAI.AgentToolConfigParamHistory.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
