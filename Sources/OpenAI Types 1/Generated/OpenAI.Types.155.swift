public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Image: Hashable, Sendable, JSON.Coded {
        public var b64Json: String?
        public var encryptedEditState: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var revisedPrompt: String?

        public init(b64Json: String? = nil, encryptedEditState: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, revisedPrompt: String? = nil) {
            self.b64Json = b64Json
            self.encryptedEditState = encryptedEditState
            self.url = url
            self.revisedPrompt = revisedPrompt
        }
    }
}
