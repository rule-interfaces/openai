public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatkitConfigurationParam: Hashable, Sendable, JSON.Coded {
        public var automaticThreadTitling: OpenAI.AutomaticThreadTitlingParam?
        public var fileUpload: OpenAI.FileUploadParam?
        public var history: OpenAI.HistoryParam?

        public init(automaticThreadTitling: OpenAI.AutomaticThreadTitlingParam? = nil, fileUpload: OpenAI.FileUploadParam? = nil, history: OpenAI.HistoryParam? = nil) {
            self.automaticThreadTitling = automaticThreadTitling
            self.fileUpload = fileUpload
            self.history = history
        }
    }
}
