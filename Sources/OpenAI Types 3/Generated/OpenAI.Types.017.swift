public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTranscriptionResponseDiarizedJson: Hashable, Sendable, JSON.Coded {
        public let task: OpenAI.CreateTranscriptionResponseDiarizedJson.Task
        public var duration: Double
        public var text: String
        public var segments: [OpenAI.TranscriptionDiarizedSegment]
        public var usage: OpenAI.CreateTranscriptionResponseDiarizedJson.Usage?

        public init(duration: Double, text: String, segments: [OpenAI.TranscriptionDiarizedSegment], usage: OpenAI.CreateTranscriptionResponseDiarizedJson.Usage? = nil) {
            self.duration = duration
            self.text = text
            self.segments = segments
            self.usage = usage
            self.task = .transcribe
        }

        private init(
            task: OpenAI.CreateTranscriptionResponseDiarizedJson.Task,
            duration: Double,
            text: String,
            segments: [OpenAI.TranscriptionDiarizedSegment],
            usage: OpenAI.CreateTranscriptionResponseDiarizedJson.Usage?
        ) {
            self.task = task
            self.duration = duration
            self.text = text
            self.segments = segments
            self.usage = usage
        }
    }
}

extension OpenAI.CreateTranscriptionResponseDiarizedJson.Task {
    public var description: String { rawValue }
}

extension OpenAI.CreateTranscriptionResponseDiarizedJson.Usage {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("tokens") { return .transcriptTextUsageTokens(try OpenAI.TranscriptTextUsageTokens.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("duration") { return .transcriptTextUsageDuration(try OpenAI.TranscriptTextUsageDuration.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .transcriptTextUsageTokens(let value): try OpenAI.TranscriptTextUsageTokens.coder.json(value)
                case .transcriptTextUsageDuration(let value): try OpenAI.TranscriptTextUsageDuration.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.CreateTranscriptionResponseDiarizedJson {
    public enum Task: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transcribe
    }
}

extension OpenAI.CreateTranscriptionResponseDiarizedJson {
    public enum Usage: Hashable, Sendable, JSON.Coded {
        indirect case transcriptTextUsageTokens(OpenAI.TranscriptTextUsageTokens)
        indirect case transcriptTextUsageDuration(OpenAI.TranscriptTextUsageDuration)
        case other(JSON)
    }
}
