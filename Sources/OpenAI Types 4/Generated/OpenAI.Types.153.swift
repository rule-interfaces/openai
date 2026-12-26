public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerAutoParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ContainerAutoParam.TypeValue
        public var fileIds: [String]?
        public var memoryLimit: OpenAI.ContainerAutoParam.MemoryLimit?
        public var networkPolicy: OpenAI.ContainerAutoParam.NetworkPolicy?
        public var skills: [OpenAI.ContainerAutoParam.Skills]?

        public init(
            fileIds: [String]? = nil,
            memoryLimit: OpenAI.ContainerAutoParam.MemoryLimit? = nil,
            networkPolicy: OpenAI.ContainerAutoParam.NetworkPolicy? = nil,
            skills: [OpenAI.ContainerAutoParam.Skills]? = nil
        ) {
            self.fileIds = fileIds
            self.memoryLimit = memoryLimit
            self.networkPolicy = networkPolicy
            self.skills = skills
            self.type = .containerAuto
        }

        private init(
            type: OpenAI.ContainerAutoParam.TypeValue,
            fileIds: [String]?,
            memoryLimit: OpenAI.ContainerAutoParam.MemoryLimit?,
            networkPolicy: OpenAI.ContainerAutoParam.NetworkPolicy?,
            skills: [OpenAI.ContainerAutoParam.Skills]?
        ) {
            self.type = type
            self.fileIds = fileIds
            self.memoryLimit = memoryLimit
            self.networkPolicy = networkPolicy
            self.skills = skills
        }
    }
}

extension OpenAI.ContainerAutoParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ContainerAutoParam.MemoryLimit {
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

extension OpenAI.ContainerAutoParam.NetworkPolicy {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("allowlist") { return .containerNetworkPolicyAllowlistParam(try OpenAI.ContainerNetworkPolicyAllowlistParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("disabled") { return .containerNetworkPolicyDisabledParam(try OpenAI.ContainerNetworkPolicyDisabledParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .containerNetworkPolicyDisabledParam(let value): try OpenAI.ContainerNetworkPolicyDisabledParam.coder.json(value)
                case .containerNetworkPolicyAllowlistParam(let value): try OpenAI.ContainerNetworkPolicyAllowlistParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ContainerAutoParam.Skills {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("inline") { return .inlineSkillParam(try OpenAI.InlineSkillParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("skill_reference") { return .skillReferenceParam(try OpenAI.SkillReferenceParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .skillReferenceParam(let value): try OpenAI.SkillReferenceParam.coder.json(value)
                case .inlineSkillParam(let value): try OpenAI.InlineSkillParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ContainerAutoParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerAuto = "container_auto"
    }
}

extension OpenAI.ContainerAutoParam {
    public enum MemoryLimit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1G
        case _4G
        case _16G
        case _64G
        case other(String)
    }
}

extension OpenAI.ContainerAutoParam {
    public enum NetworkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case containerNetworkPolicyDisabledParam(OpenAI.ContainerNetworkPolicyDisabledParam)
        indirect case containerNetworkPolicyAllowlistParam(OpenAI.ContainerNetworkPolicyAllowlistParam)
        case other(JSON)
    }
}

extension OpenAI.ContainerAutoParam {
    public enum Skills: Hashable, Sendable, JSON.Coded {
        indirect case skillReferenceParam(OpenAI.SkillReferenceParam)
        indirect case inlineSkillParam(OpenAI.InlineSkillParam)
        case other(JSON)
    }
}
