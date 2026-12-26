public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UploadedJwksVerificationParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.UploadedJwksVerificationParam.TypeValue
        public var jwks: JSON

        public init(jwks: JSON) {
            self.jwks = jwks
            self.type = .uploadedJwks
        }

        private init(type: OpenAI.UploadedJwksVerificationParam.TypeValue, jwks: JSON) {
            self.type = type
            self.jwks = jwks
        }
    }
}

extension OpenAI.UploadedJwksVerificationParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.UploadedJwksVerificationParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case uploadedJwks = "uploaded_jwks"
    }
}
