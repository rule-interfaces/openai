public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseToolUsage: Hashable, Sendable, JSON.Coded {
        public var imageGen: OpenAI.ImageGenToolUsage
        public var webSearch: OpenAI.WebSearchUsage

        public init(imageGen: OpenAI.ImageGenToolUsage, webSearch: OpenAI.WebSearchUsage) {
            self.imageGen = imageGen
            self.webSearch = webSearch
        }
    }
}
