public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedTemplateSkillResourceInline: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.HostedTemplateSkillResourceInline.TypeValue
        public var name: String
        public var description: String

        public init(name: String, description: String) {
            self.name = name
            self.description = description
            self.type = .inline
        }

        private init(type: OpenAI.HostedTemplateSkillResourceInline.TypeValue, name: String, description: String) {
            self.type = type
            self.name = name
            self.description = description
        }
    }
}

extension OpenAI.HostedTemplateSkillResourceInline.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.HostedTemplateSkillResourceInline {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inline
    }
}
