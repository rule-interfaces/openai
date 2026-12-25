public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamComputerUse: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var includeScreenshots: Bool?

        public init(type: String, includeScreenshots: Bool? = nil) {
            self.type = type
            self.includeScreenshots = includeScreenshots
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamAutomations: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamMemory: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var storeId: String?
        public var instructions: String?

        public init(type: String, storeId: String? = nil, instructions: String? = nil) {
            self.type = type
            self.storeId = storeId
            self.instructions = instructions
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PersistedAgentToolConfigParamHistory: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var storeId: String?

        public init(type: String, storeId: String? = nil) {
            self.type = type
            self.storeId = storeId
        }
    }
}

extension OpenAI {
    public enum AgentEnvironmentResource: Hashable, Sendable, JSON.Coded {
        indirect case agentEnvironmentResourceNone(OpenAI.AgentEnvironmentResourceNone)
        indirect case agentEnvironmentResourceOpenaiHosted(OpenAI.AgentEnvironmentResourceOpenaiHosted)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("openai_hosted") {
                        return .agentEnvironmentResourceOpenaiHosted(try OpenAI.AgentEnvironmentResourceOpenaiHosted.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("none") { return .agentEnvironmentResourceNone(try OpenAI.AgentEnvironmentResourceNone.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .agentEnvironmentResourceNone(let value): try OpenAI.AgentEnvironmentResourceNone.coder.json(value)
                    case .agentEnvironmentResourceOpenaiHosted(let value): try OpenAI.AgentEnvironmentResourceOpenaiHosted.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
