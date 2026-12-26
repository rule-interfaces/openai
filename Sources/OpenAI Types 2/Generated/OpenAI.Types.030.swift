public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectGroup: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectGroup.Object
        public var projectId: String
        public var groupId: String
        public var groupName: String
        public var groupType: OpenAI.ProjectGroup.GroupType
        public var createdAt: Int64

        public init(projectId: String, groupId: String, groupName: String, groupType: OpenAI.ProjectGroup.GroupType, createdAt: Int64) {
            self.projectId = projectId
            self.groupId = groupId
            self.groupName = groupName
            self.groupType = groupType
            self.createdAt = createdAt
            self.object = .projectGroup
        }

        private init(object: OpenAI.ProjectGroup.Object, projectId: String, groupId: String, groupName: String, groupType: OpenAI.ProjectGroup.GroupType, createdAt: Int64) {
            self.object = object
            self.projectId = projectId
            self.groupId = groupId
            self.groupName = groupName
            self.groupType = groupType
            self.createdAt = createdAt
        }
    }
}

extension OpenAI.ProjectGroup.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectGroup.GroupType {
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

extension OpenAI.ProjectGroup {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectGroup = "project.group"
    }
}

extension OpenAI.ProjectGroup {
    public enum GroupType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case group
        case tenantGroup
        case other(String)
    }
}
