public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaEncryptedContentParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaEncryptedContentParam.TypeValue
        public var encryptedContent: String

        public init(encryptedContent: String) {
            self.encryptedContent = encryptedContent
            self.type = .encryptedContent
        }

        private init(type: OpenAI.BetaEncryptedContentParam.TypeValue, encryptedContent: String) {
            self.type = type
            self.encryptedContent = encryptedContent
        }
    }
}

extension OpenAI.BetaEncryptedContentParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaEncryptedContentParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case encryptedContent = "encrypted_content"
    }
}
