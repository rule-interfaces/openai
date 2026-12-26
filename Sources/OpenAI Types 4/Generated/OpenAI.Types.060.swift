public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SafetyCaseResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.SafetyCaseResource.Object
        public var createdAt: Int64
        public var entityIdentifier: String
        public var notice: OpenAI.SafetyCaseNotice
        public var reason: String?

        public init(id: String, createdAt: Int64, entityIdentifier: String, notice: OpenAI.SafetyCaseNotice, reason: String? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.entityIdentifier = entityIdentifier
            self.notice = notice
            self.reason = reason
            self.object = .safetyCase
        }

        private init(id: String, object: OpenAI.SafetyCaseResource.Object, createdAt: Int64, entityIdentifier: String, notice: OpenAI.SafetyCaseNotice, reason: String?) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.entityIdentifier = entityIdentifier
            self.notice = notice
            self.reason = reason
        }
    }
}

extension OpenAI.SafetyCaseResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.SafetyCaseResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case safetyCase = "safety.case"
    }
}
