public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3
public import OpenAI_Types_4

extension OpenAI {
    public enum AgentToolResource: Hashable, Sendable, JSON.Coded {
        indirect case agentToolResourceFunction(OpenAI.AgentToolResourceFunction)
        indirect case agentToolResourceProgrammaticToolCalling(OpenAI.AgentToolResourceProgrammaticToolCalling)
        indirect case agentToolResourceMcp(OpenAI.AgentToolResourceMcp)
        indirect case agentToolResourceWebSearch(OpenAI.AgentToolResourceWebSearch)
        indirect case agentToolResourceComputerUse(OpenAI.AgentToolResourceComputerUse)
        indirect case agentToolResourceAutomations(OpenAI.AgentToolResourceAutomations)
        indirect case agentToolResourceMemory(OpenAI.AgentToolResourceMemory)
        indirect case agentToolResourceHistory(OpenAI.AgentToolResourceHistory)
        case other(JSON)
    }
}

extension OpenAI.AgentToolResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("mcp") { return .agentToolResourceMcp(try OpenAI.AgentToolResourceMcp.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("function") { return .agentToolResourceFunction(try OpenAI.AgentToolResourceFunction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("web_search") { return .agentToolResourceWebSearch(try OpenAI.AgentToolResourceWebSearch.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("programmatic_tool_calling") {
                    return .agentToolResourceProgrammaticToolCalling(try OpenAI.AgentToolResourceProgrammaticToolCalling.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("computer_use") { return .agentToolResourceComputerUse(try OpenAI.AgentToolResourceComputerUse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("automations") { return .agentToolResourceAutomations(try OpenAI.AgentToolResourceAutomations.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("memory") { return .agentToolResourceMemory(try OpenAI.AgentToolResourceMemory.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("history") { return .agentToolResourceHistory(try OpenAI.AgentToolResourceHistory.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .agentToolResourceFunction(let value): try OpenAI.AgentToolResourceFunction.coder.json(value)
                case .agentToolResourceProgrammaticToolCalling(let value): try OpenAI.AgentToolResourceProgrammaticToolCalling.coder.json(value)
                case .agentToolResourceMcp(let value): try OpenAI.AgentToolResourceMcp.coder.json(value)
                case .agentToolResourceWebSearch(let value): try OpenAI.AgentToolResourceWebSearch.coder.json(value)
                case .agentToolResourceComputerUse(let value): try OpenAI.AgentToolResourceComputerUse.coder.json(value)
                case .agentToolResourceAutomations(let value): try OpenAI.AgentToolResourceAutomations.coder.json(value)
                case .agentToolResourceMemory(let value): try OpenAI.AgentToolResourceMemory.coder.json(value)
                case .agentToolResourceHistory(let value): try OpenAI.AgentToolResourceHistory.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
