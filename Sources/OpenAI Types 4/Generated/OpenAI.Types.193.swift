public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionEnvironmentStateResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var status: OpenAI.SessionEnvironmentStateResource.Status
        public var error: OpenAI.SessionEnvironmentErrorResource?

        public init(id: String, type: String, status: OpenAI.SessionEnvironmentStateResource.Status, error: OpenAI.SessionEnvironmentErrorResource? = nil) {
            self.id = id
            self.type = type
            self.status = status
            self.error = error
        }
    }
}

extension OpenAI.SessionEnvironmentStateResource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "ready": .ready
            case "connected": .connected
            case "disconnected": .disconnected
            case "suspended": .suspended
            case "expired": .expired
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .ready: "ready"
        case .connected: "connected"
        case .disconnected: "disconnected"
        case .suspended: "suspended"
        case .expired: "expired"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenAI.SessionEnvironmentStateResource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case ready
        case connected
        case disconnected
        case suspended
        case expired
        case failed
        case other(String)
    }
}
