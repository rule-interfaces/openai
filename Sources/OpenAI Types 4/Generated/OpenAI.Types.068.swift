public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: OpenAI.ThreadResource.Object
        public var createdAt: Int64
        public var status: OpenAI.ThreadResource.Status
        public var user: String
        public var title: String?

        public init(id: String, createdAt: Int64, status: OpenAI.ThreadResource.Status, user: String, title: String? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.status = status
            self.user = user
            self.title = title
            self.object = .chatkitThread
        }

        private init(id: String, object: OpenAI.ThreadResource.Object, createdAt: Int64, status: OpenAI.ThreadResource.Status, user: String, title: String?) {
            self.id = id
            self.object = object
            self.createdAt = createdAt
            self.status = status
            self.user = user
            self.title = title
        }
    }
}

extension OpenAI.ThreadResource.Object {
    public var description: String { rawValue }
}

extension OpenAI.ThreadResource.Status {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("active") { return .activeStatus(try OpenAI.ActiveStatus.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("locked") { return .lockedStatus(try OpenAI.LockedStatus.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("closed") { return .closedStatus(try OpenAI.ClosedStatus.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .activeStatus(let value): try OpenAI.ActiveStatus.coder.json(value)
                case .lockedStatus(let value): try OpenAI.LockedStatus.coder.json(value)
                case .closedStatus(let value): try OpenAI.ClosedStatus.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ThreadResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case chatkitThread = "chatkit.thread"
    }
}

extension OpenAI.ThreadResource {
    public enum Status: Hashable, Sendable, JSON.Coded {
        indirect case activeStatus(OpenAI.ActiveStatus)
        indirect case lockedStatus(OpenAI.LockedStatus)
        indirect case closedStatus(OpenAI.ClosedStatus)
        case other(JSON)
    }
}
