public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrowserAuthenticationHistoryRequestKindResourceBrowserAuthentication: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BrowserAuthenticationHistoryRequestKindResourceBrowserAuthentication.TypeValue
        public var fields: [OpenAI.BrowserAuthenticationFieldResource]
        public var options: [OpenAI.BrowserAuthenticationOptionResource]
        public var reason: String?
        public var credentialOrigin: String?

        public init(fields: [OpenAI.BrowserAuthenticationFieldResource], options: [OpenAI.BrowserAuthenticationOptionResource], reason: String? = nil, credentialOrigin: String? = nil) {
            self.fields = fields
            self.options = options
            self.reason = reason
            self.credentialOrigin = credentialOrigin
            self.type = .browserAuthentication
        }

        private init(
            type: OpenAI.BrowserAuthenticationHistoryRequestKindResourceBrowserAuthentication.TypeValue,
            fields: [OpenAI.BrowserAuthenticationFieldResource],
            options: [OpenAI.BrowserAuthenticationOptionResource],
            reason: String?,
            credentialOrigin: String?
        ) {
            self.type = type
            self.fields = fields
            self.options = options
            self.reason = reason
            self.credentialOrigin = credentialOrigin
        }
    }
}

extension OpenAI.BrowserAuthenticationHistoryRequestKindResourceBrowserAuthentication.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BrowserAuthenticationHistoryRequestKindResourceBrowserAuthentication {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case browserAuthentication = "browser_authentication"
    }
}
