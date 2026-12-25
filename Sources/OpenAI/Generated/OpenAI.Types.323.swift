public import JSON

extension OpenAI {
    public enum PersistedAgentToolResource: Hashable, Sendable, JSON.Coded {
        indirect case persistedAgentToolResourceFunction(OpenAI.PersistedAgentToolResourceFunction)
        indirect case persistedAgentToolResourceToolSearch(OpenAI.PersistedAgentToolResourceToolSearch)
        indirect case persistedAgentToolResourceProgrammaticToolCalling(OpenAI.PersistedAgentToolResourceProgrammaticToolCalling)
        indirect case persistedAgentToolResourceMcp(OpenAI.PersistedAgentToolResourceMcp)
        indirect case persistedAgentToolResourceWebSearch(OpenAI.PersistedAgentToolResourceWebSearch)
        indirect case persistedAgentToolResourceComputerUse(OpenAI.PersistedAgentToolResourceComputerUse)
        indirect case persistedAgentToolResourceAutomations(OpenAI.PersistedAgentToolResourceAutomations)
        indirect case persistedAgentToolResourceMemory(OpenAI.PersistedAgentToolResourceMemory)
        indirect case persistedAgentToolResourceHistory(OpenAI.PersistedAgentToolResourceHistory)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("mcp") { return .persistedAgentToolResourceMcp(try OpenAI.PersistedAgentToolResourceMcp.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("function") { return .persistedAgentToolResourceFunction(try OpenAI.PersistedAgentToolResourceFunction.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("web_search") { return .persistedAgentToolResourceWebSearch(try OpenAI.PersistedAgentToolResourceWebSearch.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("programmatic_tool_calling") {
                        return .persistedAgentToolResourceProgrammaticToolCalling(try OpenAI.PersistedAgentToolResourceProgrammaticToolCalling.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("computer_use") {
                        return .persistedAgentToolResourceComputerUse(try OpenAI.PersistedAgentToolResourceComputerUse.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("tool_search") { return .persistedAgentToolResourceToolSearch(try OpenAI.PersistedAgentToolResourceToolSearch.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("automations") {
                        return .persistedAgentToolResourceAutomations(try OpenAI.PersistedAgentToolResourceAutomations.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("memory") { return .persistedAgentToolResourceMemory(try OpenAI.PersistedAgentToolResourceMemory.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("history") { return .persistedAgentToolResourceHistory(try OpenAI.PersistedAgentToolResourceHistory.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .persistedAgentToolResourceFunction(let value): try OpenAI.PersistedAgentToolResourceFunction.coder.json(value)
                    case .persistedAgentToolResourceToolSearch(let value): try OpenAI.PersistedAgentToolResourceToolSearch.coder.json(value)
                    case .persistedAgentToolResourceProgrammaticToolCalling(let value): try OpenAI.PersistedAgentToolResourceProgrammaticToolCalling.coder.json(value)
                    case .persistedAgentToolResourceMcp(let value): try OpenAI.PersistedAgentToolResourceMcp.coder.json(value)
                    case .persistedAgentToolResourceWebSearch(let value): try OpenAI.PersistedAgentToolResourceWebSearch.coder.json(value)
                    case .persistedAgentToolResourceComputerUse(let value): try OpenAI.PersistedAgentToolResourceComputerUse.coder.json(value)
                    case .persistedAgentToolResourceAutomations(let value): try OpenAI.PersistedAgentToolResourceAutomations.coder.json(value)
                    case .persistedAgentToolResourceMemory(let value): try OpenAI.PersistedAgentToolResourceMemory.coder.json(value)
                    case .persistedAgentToolResourceHistory(let value): try OpenAI.PersistedAgentToolResourceHistory.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
