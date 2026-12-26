public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadedJwksVerification: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.UploadedJwksVerification.TypeValue
        public var jwks: JSON

        public init(jwks: JSON) {
            self.jwks = jwks
            self.type = .uploadedJwks
        }

        private init(type: OpenAI.UploadedJwksVerification.TypeValue, jwks: JSON) {
            self.type = type
            self.jwks = jwks
        }
    }
}

extension OpenAI.UploadedJwksVerification.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.UploadedJwksVerification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case uploadedJwks = "uploaded_jwks"
    }
}
