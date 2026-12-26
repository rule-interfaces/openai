public import JSON
public import JSON_Macros
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenToolCall: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ImageGenToolCall.TypeValue
        public var id: String
        public var status: OpenAI.ImageGenToolCall.Status
        public var result: String?
        public var error: OpenAI.ImageGenToolCallError?
        public var size: OpenAI.ImageGenToolCall.Size?
        public var quality: OpenAI.ImageGenToolCall.Quality?
        public var action: OpenAI.ImageGenToolCall.Action?
        public var background: OpenAI.ImageGenToolCall.Background?
        public var outputFormat: OpenAI.ImageGenToolCall.OutputFormat?
        public var svgUsage: OpenAI.SvgUsage?
        public var revisedPrompt: String?

        public init(
            id: String,
            status: OpenAI.ImageGenToolCall.Status,
            result: String? = nil,
            error: OpenAI.ImageGenToolCallError? = nil,
            size: OpenAI.ImageGenToolCall.Size? = nil,
            quality: OpenAI.ImageGenToolCall.Quality? = nil,
            action: OpenAI.ImageGenToolCall.Action? = nil,
            background: OpenAI.ImageGenToolCall.Background? = nil,
            outputFormat: OpenAI.ImageGenToolCall.OutputFormat? = nil,
            svgUsage: OpenAI.SvgUsage? = nil,
            revisedPrompt: String? = nil
        ) {
            self.id = id
            self.status = status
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
            type: OpenAI.ImageGenToolCall.TypeValue,
            id: String,
            status: OpenAI.ImageGenToolCall.Status,
            result: String?,
            error: OpenAI.ImageGenToolCallError?,
            size: OpenAI.ImageGenToolCall.Size?,
            quality: OpenAI.ImageGenToolCall.Quality?,
            action: OpenAI.ImageGenToolCall.Action?,
            background: OpenAI.ImageGenToolCall.Background?,
            outputFormat: OpenAI.ImageGenToolCall.OutputFormat?,
            svgUsage: OpenAI.SvgUsage?,
            revisedPrompt: String?
        ) {
            self.type = type
            self.id = id
            self.status = status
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

extension OpenAI.ImageGenToolCall.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ImageGenToolCall.Status {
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

extension OpenAI.ImageGenToolCall.Size.Choice {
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

extension OpenAI.ImageGenToolCall.Size {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString && [.string("1024x1024"), .string("1024x1536"), .string("1536x1024")].contains(json) {
                    return .choice(try OpenAI.ImageGenToolCall.Size.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.ImageGenToolCall.Size.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ImageGenToolCall.Size {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1024X1024
        case _1024X1536
        case _1536X1024
        case other(String)
    }
}

extension OpenAI.ImageGenToolCall.Quality {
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

extension OpenAI.ImageGenToolCall.Action {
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

extension OpenAI.ImageGenToolCall.Background {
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

extension OpenAI.ImageGenToolCall.OutputFormat {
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

extension OpenAI.ImageGenToolCall {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageGenerationCall = "image_generation_call"
    }
}

extension OpenAI.ImageGenToolCall {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case generating
        case failed
        case other(String)
    }
}

extension OpenAI.ImageGenToolCall {
    public enum Size: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.ImageGenToolCall.Size.Choice)
        case other(JSON)
    }
}

extension OpenAI.ImageGenToolCall {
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

extension OpenAI.ImageGenToolCall {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generate
        case edit
        case auto
        case other(String)
    }
}

extension OpenAI.ImageGenToolCall {
    public enum Background: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transparent
        case opaque
        case auto
        case other(String)
    }
}

extension OpenAI.ImageGenToolCall {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case webp
        case jpeg
        case gif
        case svg
        case other(String)
    }
}
