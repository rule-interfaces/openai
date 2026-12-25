public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextParam: Hashable, Sendable, JSON.Coded {
        public var format: OpenAI.TextFormatParam?
        public var verbosity: OpenAI.TextParam.Verbosity?

        public init(format: OpenAI.TextFormatParam? = nil, verbosity: OpenAI.TextParam.Verbosity? = nil) {
            self.format = format
            self.verbosity = verbosity
        }
    }
}

extension OpenAI.TextParam {
    public enum Verbosity: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case medium
        case high
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "low": .low
                case "medium": .medium
                case "high": .high
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    public enum PersistedAgentToolConfigParam: Hashable, Sendable, JSON.Coded {
        indirect case persistedAgentToolConfigParamFunction(OpenAI.PersistedAgentToolConfigParamFunction)
        indirect case persistedAgentToolConfigParamToolSearch(OpenAI.PersistedAgentToolConfigParamToolSearch)
        indirect case persistedAgentToolConfigParamProgrammaticToolCalling(OpenAI.PersistedAgentToolConfigParamProgrammaticToolCalling)
        indirect case persistedAgentToolConfigParamMcp(OpenAI.PersistedAgentToolConfigParamMcp)
        indirect case persistedAgentToolConfigParamWebSearch(OpenAI.PersistedAgentToolConfigParamWebSearch)
        indirect case persistedAgentToolConfigParamComputerUse(OpenAI.PersistedAgentToolConfigParamComputerUse)
        indirect case persistedAgentToolConfigParamAutomations(OpenAI.PersistedAgentToolConfigParamAutomations)
        indirect case persistedAgentToolConfigParamMemory(OpenAI.PersistedAgentToolConfigParamMemory)
        indirect case persistedAgentToolConfigParamHistory(OpenAI.PersistedAgentToolConfigParamHistory)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("function") { return .persistedAgentToolConfigParamFunction(try OpenAI.PersistedAgentToolConfigParamFunction.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("mcp") { return .persistedAgentToolConfigParamMcp(try OpenAI.PersistedAgentToolConfigParamMcp.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("tool_search") {
                        return .persistedAgentToolConfigParamToolSearch(try OpenAI.PersistedAgentToolConfigParamToolSearch.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("programmatic_tool_calling") {
                        return .persistedAgentToolConfigParamProgrammaticToolCalling(try OpenAI.PersistedAgentToolConfigParamProgrammaticToolCalling.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("web_search") {
                        return .persistedAgentToolConfigParamWebSearch(try OpenAI.PersistedAgentToolConfigParamWebSearch.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("computer_use") {
                        return .persistedAgentToolConfigParamComputerUse(try OpenAI.PersistedAgentToolConfigParamComputerUse.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("automations") {
                        return .persistedAgentToolConfigParamAutomations(try OpenAI.PersistedAgentToolConfigParamAutomations.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("memory") { return .persistedAgentToolConfigParamMemory(try OpenAI.PersistedAgentToolConfigParamMemory.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("history") { return .persistedAgentToolConfigParamHistory(try OpenAI.PersistedAgentToolConfigParamHistory.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .persistedAgentToolConfigParamFunction(let value): try OpenAI.PersistedAgentToolConfigParamFunction.coder.json(value)
                    case .persistedAgentToolConfigParamToolSearch(let value): try OpenAI.PersistedAgentToolConfigParamToolSearch.coder.json(value)
                    case .persistedAgentToolConfigParamProgrammaticToolCalling(let value): try OpenAI.PersistedAgentToolConfigParamProgrammaticToolCalling.coder.json(value)
                    case .persistedAgentToolConfigParamMcp(let value): try OpenAI.PersistedAgentToolConfigParamMcp.coder.json(value)
                    case .persistedAgentToolConfigParamWebSearch(let value): try OpenAI.PersistedAgentToolConfigParamWebSearch.coder.json(value)
                    case .persistedAgentToolConfigParamComputerUse(let value): try OpenAI.PersistedAgentToolConfigParamComputerUse.coder.json(value)
                    case .persistedAgentToolConfigParamAutomations(let value): try OpenAI.PersistedAgentToolConfigParamAutomations.coder.json(value)
                    case .persistedAgentToolConfigParamMemory(let value): try OpenAI.PersistedAgentToolConfigParamMemory.coder.json(value)
                    case .persistedAgentToolConfigParamHistory(let value): try OpenAI.PersistedAgentToolConfigParamHistory.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
