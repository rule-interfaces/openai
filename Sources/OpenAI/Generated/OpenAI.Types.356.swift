public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoCodeInterpreterToolParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var fileIds: [String]?
        public var memoryLimit: OpenAI.AutoCodeInterpreterToolParam.MemoryLimit?
        public var networkPolicy: OpenAI.AutoCodeInterpreterToolParam.NetworkPolicy?

        public init(
            type: String,
            fileIds: [String]? = nil,
            memoryLimit: OpenAI.AutoCodeInterpreterToolParam.MemoryLimit? = nil,
            networkPolicy: OpenAI.AutoCodeInterpreterToolParam.NetworkPolicy? = nil
        ) {
            self.type = type
            self.fileIds = fileIds
            self.memoryLimit = memoryLimit
            self.networkPolicy = networkPolicy
        }
    }
}

extension OpenAI.AutoCodeInterpreterToolParam {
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

extension OpenAI.AutoCodeInterpreterToolParam {
    public enum NetworkPolicy: Hashable, Sendable, JSON.Coded {
        indirect case containerNetworkPolicyDisabledParam(OpenAI.ContainerNetworkPolicyDisabledParam)
        indirect case containerNetworkPolicyAllowlistParam(OpenAI.ContainerNetworkPolicyAllowlistParam)
        case other(JSON)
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
}
