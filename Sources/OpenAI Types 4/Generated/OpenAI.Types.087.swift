public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaResponseToolUsage: Hashable, Sendable, JSON.Coded {
        public var imageGen: OpenAI.BetaImageGenToolUsage
        public var webSearch: OpenAI.BetaWebSearchUsage

        public init(imageGen: OpenAI.BetaImageGenToolUsage, webSearch: OpenAI.BetaWebSearchUsage) {
            self.imageGen = imageGen
            self.webSearch = webSearch
        }
    }
}
