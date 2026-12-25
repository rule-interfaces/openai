public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedHealthAlertRuleResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var deleted: Bool

        public init(id: String, object: String, deleted: Bool) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectListResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var data: [OpenAI.Project]
        public var hasMore: Bool
        public var firstId: String?
        public var lastId: String?

        public init(object: String, data: [OpenAI.Project], hasMore: Bool, firstId: String? = nil, lastId: String? = nil) {
            self.object = object
            self.data = data
            self.hasMore = hasMore
            self.firstId = firstId
            self.lastId = lastId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var object: String
        public var createdAt: Int64
        public var name: String?
        public var archivedAt: Int64?
        public var status: String?
        public var externalKeyId: String?
        public var residency: OpenAI.Project.Residency?
        public var accessPrograms: OpenAI.PublicProjectAccessPrograms?

        public init(
            id: String,
            object: String,
            createdAt: Int64,
            name: String? = nil,
            archivedAt: Int64? = nil,
            status: String? = nil,
            externalKeyId: String? = nil,
            residency: OpenAI.Project.Residency? = nil,
            accessPrograms: OpenAI.PublicProjectAccessPrograms? = nil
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

extension OpenAI.Project {
    public enum Residency: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case gLOBAL
        case uSSTORAGEPROCESSING
        case eUSTORAGEPROCESSING
        case jPSTORAGE
        case jPSTORAGEPROCESSING
        case kRSTORAGE
        case cASTORAGE
        case sGSTORAGE
        case iNSTORAGE
        case iNSTORAGEPROCESSING
        case aUSTORAGE
        case aUSTORAGEPROCESSING
        case gBSTORAGE
        case aESTORAGE
        case aESTORAGEPROCESSING
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "GLOBAL": .gLOBAL
                case "US_STORAGE_PROCESSING": .uSSTORAGEPROCESSING
                case "EU_STORAGE_PROCESSING": .eUSTORAGEPROCESSING
                case "JP_STORAGE": .jPSTORAGE
                case "JP_STORAGE_PROCESSING": .jPSTORAGEPROCESSING
                case "KR_STORAGE": .kRSTORAGE
                case "CA_STORAGE": .cASTORAGE
                case "SG_STORAGE": .sGSTORAGE
                case "IN_STORAGE": .iNSTORAGE
                case "IN_STORAGE_PROCESSING": .iNSTORAGEPROCESSING
                case "AU_STORAGE": .aUSTORAGE
                case "AU_STORAGE_PROCESSING": .aUSTORAGEPROCESSING
                case "GB_STORAGE": .gBSTORAGE
                case "AE_STORAGE": .aESTORAGE
                case "AE_STORAGE_PROCESSING": .aESTORAGEPROCESSING
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .gLOBAL: "GLOBAL"
            case .uSSTORAGEPROCESSING: "US_STORAGE_PROCESSING"
            case .eUSTORAGEPROCESSING: "EU_STORAGE_PROCESSING"
            case .jPSTORAGE: "JP_STORAGE"
            case .jPSTORAGEPROCESSING: "JP_STORAGE_PROCESSING"
            case .kRSTORAGE: "KR_STORAGE"
            case .cASTORAGE: "CA_STORAGE"
            case .sGSTORAGE: "SG_STORAGE"
            case .iNSTORAGE: "IN_STORAGE"
            case .iNSTORAGEPROCESSING: "IN_STORAGE_PROCESSING"
            case .aUSTORAGE: "AU_STORAGE"
            case .aUSTORAGEPROCESSING: "AU_STORAGE_PROCESSING"
            case .gBSTORAGE: "GB_STORAGE"
            case .aESTORAGE: "AE_STORAGE"
            case .aESTORAGEPROCESSING: "AE_STORAGE_PROCESSING"
            case .other(let value): value
            }
        }
    }
}
