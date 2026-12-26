public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum HostedTemplateSkillResource: Hashable, Sendable, JSON.Coded {
        indirect case hostedTemplateSkillResourceSkillReference(OpenAI.HostedTemplateSkillResourceSkillReference)
        indirect case hostedTemplateSkillResourceInline(OpenAI.HostedTemplateSkillResourceInline)
        case other(JSON)
    }
}

extension OpenAI.HostedTemplateSkillResource {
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
