public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectModelPermissions: Hashable, Sendable, JSON.Coded {
        public let object: OpenAI.ProjectModelPermissions.Object
        public var mode: OpenAI.ProjectModelPermissions.Mode
        public var modelIds: [String]

        public init(mode: OpenAI.ProjectModelPermissions.Mode, modelIds: [String]) {
            self.mode = mode
            self.modelIds = modelIds
            self.object = .projectModelPermissions
        }

        private init(object: OpenAI.ProjectModelPermissions.Object, mode: OpenAI.ProjectModelPermissions.Mode, modelIds: [String]) {
            self.object = object
            self.mode = mode
            self.modelIds = modelIds
        }
    }
}

extension OpenAI.ProjectModelPermissions.Object {
    public var description: String { rawValue }
}

extension OpenAI.ProjectModelPermissions.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow_list": .allowList
            case "deny_list": .denyList
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allowList: "allow_list"
        case .denyList: "deny_list"
        case .other(let value): value
        }
    }
}

extension OpenAI.ProjectModelPermissions {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case projectModelPermissions = "project.model_permissions"
    }
}

extension OpenAI.ProjectModelPermissions {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allowList
        case denyList
        case other(String)
    }
}
