public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveHostedShellContainerAutoParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveHostedShellContainerAutoParam.TypeValue
        public var fileIds: [String]?
        public var memoryLimit: OpenAI.LiveHostedShellContainerAutoParam.MemoryLimit?
        public var networkPolicy: OpenAI.LiveHostedShellContainerAutoParam.NetworkPolicy?
        public var skills: [OpenAI.LiveHostedShellContainerAutoParam.Skills]?

        public init(
            fileIds: [String]? = nil,
            memoryLimit: OpenAI.LiveHostedShellContainerAutoParam.MemoryLimit? = nil,
            networkPolicy: OpenAI.LiveHostedShellContainerAutoParam.NetworkPolicy? = nil,
            skills: [OpenAI.LiveHostedShellContainerAutoParam.Skills]? = nil
        ) {
            self.fileIds = fileIds
            self.memoryLimit = memoryLimit
            self.networkPolicy = networkPolicy
            self.skills = skills
            self.type = .containerAuto
        }

        private init(
            type: OpenAI.LiveHostedShellContainerAutoParam.TypeValue,
            fileIds: [String]?,
            memoryLimit: OpenAI.LiveHostedShellContainerAutoParam.MemoryLimit?,
            networkPolicy: OpenAI.LiveHostedShellContainerAutoParam.NetworkPolicy?,
            skills: [OpenAI.LiveHostedShellContainerAutoParam.Skills]?
        ) {
            self.type = type
            self.fileIds = fileIds
            self.memoryLimit = memoryLimit
            self.networkPolicy = networkPolicy
            self.skills = skills
        }
    }
}

extension OpenAI.LiveHostedShellContainerAutoParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveHostedShellContainerAutoParam.MemoryLimit {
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

extension OpenAI.LiveHostedShellContainerAutoParam.NetworkPolicy {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("allowlist") {
                    return .liveHostedShellNetworkPolicyAllowlistParam(try OpenAI.LiveHostedShellNetworkPolicyAllowlistParam.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("disabled") { return .liveContainerNetworkPolicyDisabledParam(try OpenAI.LiveContainerNetworkPolicyDisabledParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .liveContainerNetworkPolicyDisabledParam(let value): try OpenAI.LiveContainerNetworkPolicyDisabledParam.coder.json(value)
                case .liveHostedShellNetworkPolicyAllowlistParam(let value): try OpenAI.LiveHostedShellNetworkPolicyAllowlistParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveHostedShellContainerAutoParam.Skills {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("inline") { return .liveInlineSkillParam(try OpenAI.LiveInlineSkillParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("skill_reference") { return .liveSkillReferenceParam(try OpenAI.LiveSkillReferenceParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .liveSkillReferenceParam(let value): try OpenAI.LiveSkillReferenceParam.coder.json(value)
                case .liveInlineSkillParam(let value): try OpenAI.LiveInlineSkillParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.LiveHostedShellContainerAutoParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case containerAuto = "container_auto"
    }
}

extension OpenAI.LiveHostedShellContainerAutoParam {
    public enum MemoryLimit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1G
        case _4G
        case _16G
        case _64G
        case other(String)
    }
}

extension OpenAI.LiveHostedShellContainerAutoParam {
    public enum NetworkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case liveContainerNetworkPolicyDisabledParam(OpenAI.LiveContainerNetworkPolicyDisabledParam)
        indirect case liveHostedShellNetworkPolicyAllowlistParam(OpenAI.LiveHostedShellNetworkPolicyAllowlistParam)
        case other(JSON)
    }
}

extension OpenAI.LiveHostedShellContainerAutoParam {
    public enum Skills: Hashable, Sendable, JSON.Coded {
        indirect case liveSkillReferenceParam(OpenAI.LiveSkillReferenceParam)
        indirect case liveInlineSkillParam(OpenAI.LiveInlineSkillParam)
        case other(JSON)
    }
}
