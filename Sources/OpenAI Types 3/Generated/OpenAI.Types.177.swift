public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum HostedSkillResource: Hashable, Sendable, JSON.Coded {
        indirect case hostedSkillResourceSkillReference(OpenAI.HostedSkillResourceSkillReference)
        indirect case hostedSkillResourceInline(OpenAI.HostedSkillResourceInline)
        case other(JSON)
    }
}

extension OpenAI.HostedSkillResource {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("skill_reference") { return .hostedSkillResourceSkillReference(try OpenAI.HostedSkillResourceSkillReference.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("inline") { return .hostedSkillResourceInline(try OpenAI.HostedSkillResourceInline.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hostedSkillResourceSkillReference(let value): try OpenAI.HostedSkillResourceSkillReference.coder.json(value)
                case .hostedSkillResourceInline(let value): try OpenAI.HostedSkillResourceInline.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
