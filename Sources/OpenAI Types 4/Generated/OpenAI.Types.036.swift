public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.Project.Object
        public var createdAt: Int64
        public var name: String?
        public var archivedAt: Int64?
        public var status: String?
        public var externalKeyId: String?
        public var residency: OpenAI.Project.Residency?
        public var accessPrograms: OpenAI.PublicProjectAccessPrograms?

        public init(
            id: String,
            createdAt: Int64,
            name: String? = nil,
            archivedAt: Int64? = nil,
            status: String? = nil,
            externalKeyId: String? = nil,
            residency: OpenAI.Project.Residency? = nil,
            accessPrograms: OpenAI.PublicProjectAccessPrograms? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.name = name
            self.archivedAt = archivedAt
            self.status = status
            self.externalKeyId = externalKeyId
            self.residency = residency
            self.accessPrograms = accessPrograms
            self.object = .organizationProject
        }

        private init(
            id: String,
            object: OpenAI.Project.Object,
            createdAt: Int64,
            name: String?,
            archivedAt: Int64?,
            status: String?,
            externalKeyId: String?,
            residency: OpenAI.Project.Residency?,
            accessPrograms: OpenAI.PublicProjectAccessPrograms?
        ) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.name = name
            self.archivedAt = archivedAt
            self.status = status
            self.externalKeyId = externalKeyId
            self.residency = residency
            self.accessPrograms = accessPrograms
        }
    }
}

extension OpenAI.Project.Object {
    public var description: String { rawValue }
}

extension OpenAI.Project.Residency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GLOBAL": .global
            case "US_STORAGE_PROCESSING": .usStorageProcessing
            case "EU_STORAGE_PROCESSING": .euStorageProcessing
            case "JP_STORAGE": .jpStorage
            case "JP_STORAGE_PROCESSING": .jpStorageProcessing
            case "KR_STORAGE": .krStorage
            case "CA_STORAGE": .caStorage
            case "SG_STORAGE": .sgStorage
            case "IN_STORAGE": .inStorage
            case "IN_STORAGE_PROCESSING": .inStorageProcessing
            case "AU_STORAGE": .auStorage
            case "AU_STORAGE_PROCESSING": .auStorageProcessing
            case "GB_STORAGE": .gbStorage
            case "AE_STORAGE": .aeStorage
            case "AE_STORAGE_PROCESSING": .aeStorageProcessing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .global: "GLOBAL"
        case .usStorageProcessing: "US_STORAGE_PROCESSING"
        case .euStorageProcessing: "EU_STORAGE_PROCESSING"
        case .jpStorage: "JP_STORAGE"
        case .jpStorageProcessing: "JP_STORAGE_PROCESSING"
        case .krStorage: "KR_STORAGE"
        case .caStorage: "CA_STORAGE"
        case .sgStorage: "SG_STORAGE"
        case .inStorage: "IN_STORAGE"
        case .inStorageProcessing: "IN_STORAGE_PROCESSING"
        case .auStorage: "AU_STORAGE"
        case .auStorageProcessing: "AU_STORAGE_PROCESSING"
        case .gbStorage: "GB_STORAGE"
        case .aeStorage: "AE_STORAGE"
        case .aeStorageProcessing: "AE_STORAGE_PROCESSING"
        case .other(let value): value
        }
    }
}

extension OpenAI.Project {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationProject = "organization.project"
    }
}

extension OpenAI.Project {
    public enum Residency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case global
        case usStorageProcessing
        case euStorageProcessing
        case jpStorage
        case jpStorageProcessing
        case krStorage
        case caStorage
        case sgStorage
        case inStorage
        case inStorageProcessing
        case auStorage
        case auStorageProcessing
        case gbStorage
        case aeStorage
        case aeStorageProcessing
        case other(String)
    }
}
