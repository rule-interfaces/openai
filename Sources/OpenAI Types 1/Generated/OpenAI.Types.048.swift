public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var createdAt: Int64
        public var isScimManaged: Bool
        public var groupType: OpenAI.GroupResponse.GroupType

        public init(id: String, name: String, createdAt: Int64, isScimManaged: Bool, groupType: OpenAI.GroupResponse.GroupType) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.isScimManaged = isScimManaged
            self.groupType = groupType
        }
    }
}

extension OpenAI.GroupResponse.GroupType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "group": .group
            case "tenant_group": .tenantGroup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .group: "group"
        case .tenantGroup: "tenant_group"
        case .other(let value): value
        }
    }
}

extension OpenAI.GroupResponse {
    public enum GroupType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case group
        case tenantGroup
        case other(String)
    }
}
