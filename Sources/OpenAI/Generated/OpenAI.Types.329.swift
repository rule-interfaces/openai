public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaAutoCodeInterpreterToolParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var fileIds: [String]?
        public var memoryLimit: OpenAI.BetaAutoCodeInterpreterToolParam.MemoryLimit?
        public var networkPolicy: OpenAI.BetaAutoCodeInterpreterToolParam.NetworkPolicy?

        public init(
            type: String,
            fileIds: [String]? = nil,
            memoryLimit: OpenAI.BetaAutoCodeInterpreterToolParam.MemoryLimit? = nil,
            networkPolicy: OpenAI.BetaAutoCodeInterpreterToolParam.NetworkPolicy? = nil
        ) {
            self.type = type
            self.fileIds = fileIds
            self.memoryLimit = memoryLimit
            self.networkPolicy = networkPolicy
        }
    }
}

extension OpenAI.BetaAutoCodeInterpreterToolParam {
    public enum MemoryLimit: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case _1G
        case _4G
        case _16G
        case _64G
        case other(String)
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
        public var rawValue: String {
            switch self {
            case ._1G: "1g"
            case ._4G: "4g"
            case ._16G: "16g"
            case ._64G: "64g"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.BetaAutoCodeInterpreterToolParam {
    public enum NetworkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case betaContainerNetworkPolicyDisabledParam(OpenAI.BetaContainerNetworkPolicyDisabledParam)
        indirect case betaContainerNetworkPolicyAllowlistParam(OpenAI.BetaContainerNetworkPolicyAllowlistParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("allowlist") {
                        return .betaContainerNetworkPolicyAllowlistParam(try OpenAI.BetaContainerNetworkPolicyAllowlistParam.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("disabled") {
                        return .betaContainerNetworkPolicyDisabledParam(try OpenAI.BetaContainerNetworkPolicyDisabledParam.coder.parse(json: json))
                    }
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
}
