public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DesktopResource: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension OpenAI {
    public enum HostedTemplateSkillResource: Hashable, Sendable, JSON.Coded {
        indirect case hostedTemplateSkillResourceSkillReference(OpenAI.HostedTemplateSkillResourceSkillReference)
        indirect case hostedTemplateSkillResourceInline(OpenAI.HostedTemplateSkillResourceInline)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("inline") { return .hostedTemplateSkillResourceInline(try OpenAI.HostedTemplateSkillResourceInline.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("skill_reference") {
                        return .hostedTemplateSkillResourceSkillReference(try OpenAI.HostedTemplateSkillResourceSkillReference.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .hostedTemplateSkillResourceSkillReference(let value): try OpenAI.HostedTemplateSkillResourceSkillReference.coder.json(value)
                    case .hostedTemplateSkillResourceInline(let value): try OpenAI.HostedTemplateSkillResourceInline.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedPluginResourceInline: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String
        public var description: String

        public init(type: String, name: String, description: String) {
            self.type = type
            self.name = name
            self.description = description
        }
    }
}

extension OpenAI {
    public enum HostedTemplateFileResource: Hashable, Sendable, JSON.Coded {
        indirect case hostedTemplateFileResourceFileId(OpenAI.HostedTemplateFileResourceFileId)
        indirect case hostedTemplateFileResourceInline(OpenAI.HostedTemplateFileResourceInline)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("file_id") { return .hostedTemplateFileResourceFileId(try OpenAI.HostedTemplateFileResourceFileId.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("inline") { return .hostedTemplateFileResourceInline(try OpenAI.HostedTemplateFileResourceInline.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .hostedTemplateFileResourceFileId(let value): try OpenAI.HostedTemplateFileResourceFileId.coder.json(value)
                    case .hostedTemplateFileResourceInline(let value): try OpenAI.HostedTemplateFileResourceInline.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
