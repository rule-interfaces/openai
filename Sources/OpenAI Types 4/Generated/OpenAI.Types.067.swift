public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    public enum HostedSkillParam: Hashable, Sendable, JSON.Coded {
        indirect case hostedSkillParamSkillReference(OpenAI.HostedSkillParamSkillReference)
        indirect case hostedSkillParamInline(OpenAI.HostedSkillParamInline)
        case other(JSON)
    }
}

extension OpenAI.HostedSkillParam {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("inline") { return .hostedSkillParamInline(try OpenAI.HostedSkillParamInline.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("skill_reference") { return .hostedSkillParamSkillReference(try OpenAI.HostedSkillParamSkillReference.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .hostedSkillParamSkillReference(let value): try OpenAI.HostedSkillParamSkillReference.coder.json(value)
                case .hostedSkillParamInline(let value): try OpenAI.HostedSkillParamInline.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
