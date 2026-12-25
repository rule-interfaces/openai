public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnvironmentPackagesParam: Hashable, Sendable, JSON.Coded {
        public var python: [String]?
        public var system: [String]?
        public var npm: [String]?

        public init(python: [String]? = nil, system: [String]? = nil, npm: [String]? = nil) {
            self.python = python
            self.system = system
            self.npm = npm
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetupCommandParam: Hashable, Sendable, JSON.Coded {
        public var command: String
        public var cwd: String?

        public init(command: String, cwd: String? = nil) {
            self.command = command
            self.cwd = cwd
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NetworkPolicyParam: Hashable, Sendable, JSON.Coded {
        public var access: OpenAI.NetworkPolicyParam.Access
        public var allowedDomains: [String]?
        public var blockedDomains: [String]?

        public init(access: OpenAI.NetworkPolicyParam.Access, allowedDomains: [String]? = nil, blockedDomains: [String]? = nil) {
            self.access = access
            self.allowedDomains = allowedDomains
            self.blockedDomains = blockedDomains
        }
    }
}

extension OpenAI.NetworkPolicyParam {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case disabled
        case restricted
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "disabled": .disabled
                case "restricted": .restricted
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .restricted: "restricted"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DesktopParam: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension OpenAI {
    public enum HostedSkillParam: Hashable, Sendable, JSON.Coded {
        indirect case hostedSkillParamSkillReference(OpenAI.HostedSkillParamSkillReference)
        indirect case hostedSkillParamInline(OpenAI.HostedSkillParamInline)
        case other(JSON)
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
}
