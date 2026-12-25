public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoDimensionsParam: Hashable, Sendable, JSON.Coded {
        public var width: Int64
        public var height: Int64

        public init(width: Int64, height: Int64) {
            self.width = width
            self.height = height
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoCropParam: Hashable, Sendable, JSON.Coded {
        public var width: Int64
        public var height: Int64
        public var x: Int64
        public var y: Int64

        public init(width: Int64, height: Int64, x: Int64, y: Int64) {
            self.width = width
            self.height = height
            self.x = x
            self.y = y
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoFrameParam: Hashable, Sendable, JSON.Coded {
        public var timestampSeconds: Double
        public var imageUrl: String

        public init(timestampSeconds: Double, imageUrl: String) {
            self.timestampSeconds = timestampSeconds
            self.imageUrl = imageUrl
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoAudioParam: Hashable, Sendable, JSON.Coded {
        public var startSeconds: Double
        public var audioUrl: String

        public init(startSeconds: Double, audioUrl: String) {
            self.startSeconds = startSeconds
            self.audioUrl = audioUrl
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaToolSearchOutputFunctionToolParam: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var description: String?
        public var parameters: JSON?
        public var strict: Bool?
        public var async: Bool?
        public var outputSchema: JSON?
        public var deferLoading: Bool?
        public var allowedCallers: [OpenAI.BetaToolSearchOutputFunctionToolParam.AllowedCallers]?

        public init(
            name: String,
            type: String,
            description: String? = nil,
            parameters: JSON? = nil,
            strict: Bool? = nil,
            async: Bool? = nil,
            outputSchema: JSON? = nil,
            deferLoading: Bool? = nil,
            allowedCallers: [OpenAI.BetaToolSearchOutputFunctionToolParam.AllowedCallers]? = nil
        ) {
            self.name = name
            self.type = type
            self.description = description
            self.parameters = parameters
            self.strict = strict
            self.async = async
            self.outputSchema = outputSchema
            self.deferLoading = deferLoading
            self.allowedCallers = allowedCallers
        }
    }
}

extension OpenAI.BetaToolSearchOutputFunctionToolParam {
    public enum AllowedCallers: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case direct
        case programmatic
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "direct": .direct
                case "programmatic": .programmatic
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .direct: "direct"
            case .programmatic: "programmatic"
            case .other(let value): value
            }
        }
    }
}
