public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedSkillResourceInline: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.HostedSkillResourceInline.TypeValue
        public var name: String
        public var description: String

        public init(name: String, description: String) {
            self.name = name
            self.description = description
            self.type = .inline
        }

        private init(type: OpenAI.HostedSkillResourceInline.TypeValue, name: String, description: String) {
            self.type = type
            self.name = name
            self.description = description
        }
    }
}

extension OpenAI.HostedSkillResourceInline.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.HostedSkillResourceInline {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inline
    }
}
