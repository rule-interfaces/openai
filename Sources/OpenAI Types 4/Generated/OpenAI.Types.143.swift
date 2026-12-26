public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaImageGenToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.BetaImageGenToolCall.TypeValue
        public var id: String
        public var status: OpenAI.BetaImageGenToolCall.Status
        public var agent: OpenAI.BetaAgentTag?
        public var result: String?
        public var error: OpenAI.BetaImageGenToolCallError?
        public var size: OpenAI.BetaImageGenToolCall.Size?
        public var quality: OpenAI.BetaImageGenToolCall.Quality?
        public var action: OpenAI.BetaImageGenToolCall.Action?
        public var background: OpenAI.BetaImageGenToolCall.Background?
        public var outputFormat: OpenAI.BetaImageGenToolCall.OutputFormat?
        public var svgUsage: OpenAI.BetaSvgUsage?
        public var revisedPrompt: String?

        public init(
            id: String,
            status: OpenAI.BetaImageGenToolCall.Status,
            agent: OpenAI.BetaAgentTag? = nil,
            result: String? = nil,
            error: OpenAI.BetaImageGenToolCallError? = nil,
            size: OpenAI.BetaImageGenToolCall.Size? = nil,
            quality: OpenAI.BetaImageGenToolCall.Quality? = nil,
            action: OpenAI.BetaImageGenToolCall.Action? = nil,
            background: OpenAI.BetaImageGenToolCall.Background? = nil,
            outputFormat: OpenAI.BetaImageGenToolCall.OutputFormat? = nil,
            svgUsage: OpenAI.BetaSvgUsage? = nil,
            revisedPrompt: String? = nil
        ) {
            self.id = id
            self.status = status
            self.agent = agent
            self.result = result
            self.error = error
            self.size = size
            self.quality = quality
            self.action = action
            self.background = background
            self.outputFormat = outputFormat
            self.svgUsage = svgUsage
            self.revisedPrompt = revisedPrompt
            self.type = .imageGenerationCall
        }

        private init(
            type: OpenAI.BetaImageGenToolCall.TypeValue,
            id: String,
            status: OpenAI.BetaImageGenToolCall.Status,
            agent: OpenAI.BetaAgentTag?,
            result: String?,
            error: OpenAI.BetaImageGenToolCallError?,
            size: OpenAI.BetaImageGenToolCall.Size?,
            quality: OpenAI.BetaImageGenToolCall.Quality?,
            action: OpenAI.BetaImageGenToolCall.Action?,
            background: OpenAI.BetaImageGenToolCall.Background?,
            outputFormat: OpenAI.BetaImageGenToolCall.OutputFormat?,
            svgUsage: OpenAI.BetaSvgUsage?,
            revisedPrompt: String?
        ) {
            self.type = type
            self.id = id
            self.status = status
            self.agent = agent
            self.result = result
            self.error = error
            self.size = size
            self.quality = quality
            self.action = action
            self.background = background
            self.outputFormat = outputFormat
            self.svgUsage = svgUsage
            self.revisedPrompt = revisedPrompt
        }
    }
}

extension OpenAI.BetaImageGenToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.BetaImageGenToolCall.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "completed": .completed
            case "generating": .generating
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .completed: "completed"
        case .generating: "generating"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaImageGenToolCall.Size.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1024x1024": ._1024X1024
            case "1024x1536": ._1024X1536
            case "1536x1024": ._1536X1024
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1024X1024: "1024x1024"
        case ._1024X1536: "1024x1536"
        case ._1536X1024: "1536x1024"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaImageGenToolCall.Size {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString && [.string("1024x1024"), .string("1024x1536"), .string("1536x1024")].contains(json) {
                    return .choice(try OpenAI.BetaImageGenToolCall.Size.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.BetaImageGenToolCall.Size.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.BetaImageGenToolCall.Size {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1024X1024
        case _1024X1536
        case _1536X1024
        case other(String)
    }
}

extension OpenAI.BetaImageGenToolCall.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            case "max": .max
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .xhigh: "xhigh"
        case .max: "max"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaImageGenToolCall.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generate": .generate
            case "edit": .edit
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generate: "generate"
        case .edit: "edit"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaImageGenToolCall.Background {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "transparent": .transparent
            case "opaque": .opaque
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .transparent: "transparent"
        case .opaque: "opaque"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaImageGenToolCall.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "png": .png
            case "webp": .webp
            case "jpeg": .jpeg
            case "gif": .gif
            case "svg": .svg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .png: "png"
        case .webp: "webp"
        case .jpeg: "jpeg"
        case .gif: "gif"
        case .svg: "svg"
        case .other(let value): value
        }
    }
}

extension OpenAI.BetaImageGenToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageGenerationCall = "image_generation_call"
    }
}

extension OpenAI.BetaImageGenToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case generating
        case failed
        case other(String)
    }
}

extension OpenAI.BetaImageGenToolCall {
    public enum Size: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.BetaImageGenToolCall.Size.Choice)
        case other(JSON)
    }
}

extension OpenAI.BetaImageGenToolCall {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case xhigh
        case max
        case auto
        case other(String)
    }
}

extension OpenAI.BetaImageGenToolCall {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generate
        case edit
        case auto
        case other(String)
    }
}

extension OpenAI.BetaImageGenToolCall {
    public enum Background: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transparent
        case opaque
        case auto
        case other(String)
    }
}

extension OpenAI.BetaImageGenToolCall {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case webp
        case jpeg
        case gif
        case svg
        case other(String)
    }
}
