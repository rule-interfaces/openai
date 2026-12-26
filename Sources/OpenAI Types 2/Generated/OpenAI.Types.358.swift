public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveSpecificWebSearchPreviewParam: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.LiveSpecificWebSearchPreviewParam.TypeValue

        public init() {
            self.type = .webSearchPreview
        }

        private init(type: OpenAI.LiveSpecificWebSearchPreviewParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.LiveSpecificWebSearchPreviewParam.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.LiveSpecificWebSearchPreviewParam {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webSearchPreview = "web_search_preview"
    }
}
