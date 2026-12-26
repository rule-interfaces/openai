public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUseApprovalRequestKindResourceBrowserOriginAccess: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ComputerUseApprovalRequestKindResourceBrowserOriginAccess.TypeValue
        public var origin: String
        public var reason: String?

        public init(origin: String, reason: String? = nil) {
            self.origin = origin
            self.reason = reason
            self.type = .browserOriginAccess
        }

        private init(type: OpenAI.ComputerUseApprovalRequestKindResourceBrowserOriginAccess.TypeValue, origin: String, reason: String?) {
            self.type = type
            self.origin = origin
            self.reason = reason
        }
    }
}

extension OpenAI.ComputerUseApprovalRequestKindResourceBrowserOriginAccess.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ComputerUseApprovalRequestKindResourceBrowserOriginAccess {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case browserOriginAccess = "browser_origin_access"
    }
}
