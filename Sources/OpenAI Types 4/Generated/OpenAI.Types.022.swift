public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateCSAMModerationResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let model: OpenAI.CreateCSAMModerationResponse.Model
        public var results: [OpenAI.CSAMModerationResult]

        public init(id: String, results: [OpenAI.CSAMModerationResult]) {
            self.id = id
            self.results = results
            self.model = .omniModerationCsamLatest
        }

        private init(id: String, model: OpenAI.CreateCSAMModerationResponse.Model, results: [OpenAI.CSAMModerationResult]) {
            self.id = id
            self.model = model
            self.results = results
        }
    }
}

extension OpenAI.CreateCSAMModerationResponse.Model {
    public var description: String { rawValue }
}

extension OpenAI.CreateCSAMModerationResponse {
    public enum Model: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case omniModerationCsamLatest = "omni-moderation-csam-latest"
    }
}
