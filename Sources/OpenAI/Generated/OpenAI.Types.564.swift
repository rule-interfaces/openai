public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveContainerReferenceParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var containerId: String

        public init(type: String, containerId: String) {
            self.type = type
            self.containerId = containerId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveLocalEnvironmentParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var skills: [OpenAI.LiveLocalSkillParam]?

        public init(type: String, skills: [OpenAI.LiveLocalSkillParam]? = nil) {
            self.type = type
            self.skills = skills
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveMCPToolFilterParam: Hashable, Sendable, JSON.Coded {
        public var toolNames: [String]?
        public var readOnly: Bool?

        public init(toolNames: [String]? = nil, readOnly: Bool? = nil) {
            self.toolNames = toolNames
            self.readOnly = readOnly
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveMCPRequireApprovalFilterParam: Hashable, Sendable, JSON.Coded {
        public var always: OpenAI.LiveMCPToolFilterParam?
        public var never: OpenAI.LiveMCPToolFilterParam?

        public init(always: OpenAI.LiveMCPToolFilterParam? = nil, never: OpenAI.LiveMCPToolFilterParam? = nil) {
            self.always = always
            self.never = never
        }
    }
}
