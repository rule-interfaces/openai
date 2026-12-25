extension OpenAI.Path {
    public struct Project: Sendable {
        let contract: OpenAI.API
        let projectId: String
        public var groups: OpenAI.Path.Project.Groups { .init(contract: contract, projectId: projectId) }
        public var roles: OpenAI.Path.Project.Roles { .init(contract: contract, projectId: projectId) }
        public var users: OpenAI.Path.Project.Users { .init(contract: contract, projectId: projectId) }
        public func group(_ groupId: String) -> OpenAI.Path.Project.Group { .init(contract: contract, projectId: projectId, groupId: groupId) }
        public func role(_ roleId: String) -> OpenAI.Path.Project.Role { .init(contract: contract, projectId: projectId, roleId: roleId) }
        public func user(_ userId: String) -> OpenAI.Path.Project.User { .init(contract: contract, projectId: projectId, userId: userId) }

        public struct Groups: Sendable {
            let contract: OpenAI.API
            let projectId: String
        }

        public struct Roles: Sendable {
            let contract: OpenAI.API
            let projectId: String
            public func list(limit: Int64? = nil, after: String? = nil, order: OpenAI.API.Projects.Roles.Request.ListQuery.Order? = nil) async throws(OpenAI.Failure) -> OpenAI.PublicRoleListResource {
                try await self.contract.projects.roles.list(projectId: self.projectId, OpenAI.API.Projects.Roles.Request.ListQuery(limit: limit, after: after, order: order))
            }
            public func create(roleName: String, permissions: [String], description: String? = nil) async throws(OpenAI.Failure) -> OpenAI.Role {
                try await self.contract.projects.roles.create(
                    projectId: self.projectId,
                    OpenAI.API.Projects.Roles.Request.Create(roleName: roleName, permissions: permissions, description: description)
                )
            }
        }

        public struct Users: Sendable {
            let contract: OpenAI.API
            let projectId: String
        }

        public struct Group: Sendable {
            let contract: OpenAI.API
            let projectId: String
            let groupId: String
            public var roles: OpenAI.Path.Project.Group.Roles { .init(contract: contract, projectId: projectId, groupId: groupId) }
            public func role(_ roleId: String) -> OpenAI.Path.Project.Group.Role { .init(contract: contract, projectId: projectId, groupId: groupId, roleId: roleId) }

            public struct Roles: Sendable {
                let contract: OpenAI.API
                let projectId: String
                let groupId: String
                public func list(
                    limit: Int64? = nil,
                    after: String? = nil,
                    order: OpenAI.API.Projects.Groups.Roles.Request.ListQuery.Order? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.RoleListResource {
                    try await self.contract.projects.groups.roles.list(
                        projectId: self.projectId,
                        groupId: self.groupId,
                        OpenAI.API.Projects.Groups.Roles.Request.ListQuery(limit: limit, after: after, order: order)
                    )
                }
                public func create(roleId: String) async throws(OpenAI.Failure) -> OpenAI.GroupRoleAssignment {
                    try await self.contract.projects.groups.roles.create(projectId: self.projectId, groupId: self.groupId, OpenAI.API.Projects.Groups.Roles.Request.Create(roleId: roleId))
                }
            }

            public struct Role: Sendable {
                let contract: OpenAI.API
                let projectId: String
                let groupId: String
                let roleId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.AssignedRoleDetails {
                    try await self.contract.projects.groups.roles.get(projectId: self.projectId, groupId: self.groupId, roleId: self.roleId)
                }
                public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedRoleAssignmentResource {
                    try await self.contract.projects.groups.roles.delete(projectId: self.projectId, groupId: self.groupId, roleId: self.roleId)
                }
            }
        }

        public struct Role: Sendable {
            let contract: OpenAI.API
            let projectId: String
            let roleId: String
            public func get() async throws(OpenAI.Failure) -> OpenAI.Role { try await self.contract.projects.roles.get(projectId: self.projectId, roleId: self.roleId) }
            public func update(permissions: [String]? = nil, description: String? = nil, roleName: String? = nil) async throws(OpenAI.Failure) -> OpenAI.Role {
                try await self.contract.projects.roles.update(
                    projectId: self.projectId,
                    roleId: self.roleId,
                    OpenAI.API.Projects.Roles.Request.Update(permissions: permissions, description: description, roleName: roleName)
                )
            }
            public func delete() async throws(OpenAI.Failure) -> OpenAI.RoleDeletedResource { try await self.contract.projects.roles.delete(projectId: self.projectId, roleId: self.roleId) }
        }

        public struct User: Sendable {
            let contract: OpenAI.API
            let projectId: String
            let userId: String
            public var roles: OpenAI.Path.Project.User.Roles { .init(contract: contract, projectId: projectId, userId: userId) }
            public func role(_ roleId: String) -> OpenAI.Path.Project.User.Role { .init(contract: contract, projectId: projectId, userId: userId, roleId: roleId) }

            public struct Roles: Sendable {
                let contract: OpenAI.API
                let projectId: String
                let userId: String
                public func list(
                    limit: Int64? = nil,
                    after: String? = nil,
                    order: OpenAI.API.Projects.Users.Roles.Request.ListQuery.Order? = nil
                ) async throws(OpenAI.Failure) -> OpenAI.RoleListResource {
                    try await self.contract.projects.users.roles.list(
                        projectId: self.projectId,
                        userId: self.userId,
                        OpenAI.API.Projects.Users.Roles.Request.ListQuery(limit: limit, after: after, order: order)
                    )
                }
                public func create(roleId: String) async throws(OpenAI.Failure) -> OpenAI.UserRoleAssignment {
                    try await self.contract.projects.users.roles.create(projectId: self.projectId, userId: self.userId, OpenAI.API.Projects.Users.Roles.Request.Create(roleId: roleId))
                }
            }

            public struct Role: Sendable {
                let contract: OpenAI.API
                let projectId: String
                let userId: String
                let roleId: String
                public func get() async throws(OpenAI.Failure) -> OpenAI.AssignedRoleDetails {
                    try await self.contract.projects.users.roles.get(projectId: self.projectId, userId: self.userId, roleId: self.roleId)
                }
                public func delete() async throws(OpenAI.Failure) -> OpenAI.DeletedRoleAssignmentResource {
                    try await self.contract.projects.users.roles.delete(projectId: self.projectId, userId: self.userId, roleId: self.roleId)
                }
            }
        }
    }
}
