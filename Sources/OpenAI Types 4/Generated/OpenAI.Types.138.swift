public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaContainerAutoParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaContainerAutoParam.TypeValue
        public var fileIds: [String]?
        public var memoryLimit: OpenAI.BetaContainerAutoParam.MemoryLimit?
        public var networkPolicy: OpenAI.BetaContainerAutoParam.NetworkPolicy?
        public var skills: [OpenAI.BetaContainerAutoParam.Skills]?

        public init(
            fileIds: [String]? = nil,
            memoryLimit: OpenAI.BetaContainerAutoParam.MemoryLimit? = nil,
            networkPolicy: OpenAI.BetaContainerAutoParam.NetworkPolicy? = nil,
            skills: [OpenAI.BetaContainerAutoParam.Skills]? = nil
        ) {
            self.fileIds = fileIds
            self.memoryLimit = memoryLimit
            self.networkPolicy = networkPolicy
            self.skills = skills
            self.type = .containerAuto
        }

        private init(
            type: OpenAI.BetaContainerAutoParam.TypeValue,
            fileIds: [String]?,
            memoryLimit: OpenAI.BetaContainerAutoParam.MemoryLimit?,
            networkPolicy: OpenAI.BetaContainerAutoParam.NetworkPolicy?,
            skills: [OpenAI.BetaContainerAutoParam.Skills]?
        ) {
            self.type = type
            self.fileIds = fileIds
            self.memoryLimit = memoryLimit
            self.networkPolicy = networkPolicy
            self.skills = skills
        }
    }
}

extension OpenAI.BetaContainerAutoParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaContainerAutoParam.MemoryLimit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1g": ._1G
            case "4g": ._4G
            case "16g": ._16G
            case "64g": ._64G
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1G: "1g"
        case ._4G: "4g"
        case ._16G: "16g"
        case ._64G: "64g"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaContainerAutoParam.NetworkPolicy {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("allowlist") {
                    return .betaContainerNetworkPolicyAllowlistParam(try OpenAI.BetaContainerNetworkPolicyAllowlistParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("disabled") { return .betaContainerNetworkPolicyDisabledParam(try OpenAI.BetaContainerNetworkPolicyDisabledParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaContainerNetworkPolicyDisabledParam(let value): try OpenAI.BetaContainerNetworkPolicyDisabledParam.coder.json(value)
                case .betaContainerNetworkPolicyAllowlistParam(let value): try OpenAI.BetaContainerNetworkPolicyAllowlistParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaContainerAutoParam.Skills {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("inline") { return .betaInlineSkillParam(try OpenAI.BetaInlineSkillParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("skill_reference") { return .betaSkillReferenceParam(try OpenAI.BetaSkillReferenceParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .betaSkillReferenceParam(let value): try OpenAI.BetaSkillReferenceParam.coder.json(value)
                case .betaInlineSkillParam(let value): try OpenAI.BetaInlineSkillParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaContainerAutoParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerAuto = "container_auto"
    }
}

extension OpenAI.BetaContainerAutoParam {
    public enum MemoryLimit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1G
        case _4G
        case _16G
        case _64G
        case other(String)
    }
}

extension OpenAI.BetaContainerAutoParam {
    public enum NetworkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case betaContainerNetworkPolicyDisabledParam(OpenAI.BetaContainerNetworkPolicyDisabledParam)
        indirect case betaContainerNetworkPolicyAllowlistParam(OpenAI.BetaContainerNetworkPolicyAllowlistParam)
        case other(JSON)
    }
}

extension OpenAI.BetaContainerAutoParam {
    public enum Skills: Hashable, Sendable, JSON.Coded {
        indirect case betaSkillReferenceParam(OpenAI.BetaSkillReferenceParam)
        indirect case betaInlineSkillParam(OpenAI.BetaInlineSkillParam)
        case other(JSON)
    }
}
