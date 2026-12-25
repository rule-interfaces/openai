public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGroupListResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.ProjectGroup]
        public var hasMore: Bool
        public var next: String?

        public init(object: String, data: [OpenAI.ProjectGroup], hasMore: Bool, next: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.next = next
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGroup: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var projectId: String
        public var groupId: String
        public var groupName: String
        public var groupType: OpenAI.ProjectGroup.GroupType
        public var createdAt: Int64

        public init(object: String, projectId: String, groupId: String, groupName: String, groupType: OpenAI.ProjectGroup.GroupType, createdAt: Int64) {
            self.object = object
            self.projectId = projectId
            self.groupId = groupId
            self.groupName = groupName
            self.groupType = groupType
            self.createdAt = createdAt
        }
    }
}

extension OpenAI.ProjectGroup {
    public enum GroupType: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case group
        case tenantGroup
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "group": .group
                case "tenant_group": .tenantGroup
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .group: "group"
            case .tenantGroup: "tenant_group"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGroupDeletedResource: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var deleted: Bool

        public init(object: String, deleted: Bool) {
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectHostedToolPermissions: Hashable, Sendable, JSON.Coded {
        public var fileSearch: OpenAI.HostedToolPermission
        public var webSearch: OpenAI.HostedToolPermission
        public var imageGeneration: OpenAI.HostedToolPermission
        public var mcp: OpenAI.HostedToolPermission
        public var codeInterpreter: OpenAI.HostedToolPermission

        public init(
            fileSearch: OpenAI.HostedToolPermission,
            webSearch: OpenAI.HostedToolPermission,
            imageGeneration: OpenAI.HostedToolPermission,
            mcp: OpenAI.HostedToolPermission,
            codeInterpreter: OpenAI.HostedToolPermission
        ) {
            self.fileSearch = fileSearch
            self.webSearch = webSearch
            self.imageGeneration = imageGeneration
            self.mcp = mcp
            self.codeInterpreter = codeInterpreter
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedToolPermissionUpdate: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
