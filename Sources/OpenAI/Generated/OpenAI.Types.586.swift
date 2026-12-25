public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveContainerNetworkPolicyDisabledParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveHostedShellNetworkPolicyAllowlistParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var allowedDomains: [String]

        public init(type: String, allowedDomains: [String]) {
            self.type = type
            self.allowedDomains = allowedDomains
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSkillReferenceParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var skillId: String
        public var version: String?

        public init(type: String, skillId: String, version: String? = nil) {
            self.type = type
            self.skillId = skillId
            self.version = version
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveInlineSkillParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String
        public var source: OpenAI.LiveInlineSkillSourceParam

        public init(type: String, name: String, description: String, source: OpenAI.LiveInlineSkillSourceParam) {
            self.type = type
            self.name = name
            self.description = description
            self.source = source
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveLocalSkillParam: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String
        public var path: String

        public init(name: String, description: String, path: String) {
            self.name = name
            self.description = description
            self.path = path
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveDecisionInputTextParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var text: String

        public init(type: String, text: String) {
            self.type = type
            self.text = text
        }
    }
}
