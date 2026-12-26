public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageEditCompletedEvent: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ImageEditCompletedEvent.TypeValue
        public var b64Json: String
        public var createdAt: Int64
        public var size: OpenAI.ImageEditCompletedEvent.Size
        public var quality: OpenAI.ImageEditCompletedEvent.Quality
        public var background: OpenAI.ImageEditCompletedEvent.Background
        public var outputFormat: OpenAI.ImageEditCompletedEvent.OutputFormat
        public var usage: OpenAI.ImagesUsage
        public var model: String?
        public var safetyIdentifier: String?

        public init(
            b64Json: String,
            createdAt: Int64,
            size: OpenAI.ImageEditCompletedEvent.Size,
            quality: OpenAI.ImageEditCompletedEvent.Quality,
            background: OpenAI.ImageEditCompletedEvent.Background,
            outputFormat: OpenAI.ImageEditCompletedEvent.OutputFormat,
            usage: OpenAI.ImagesUsage,
            model: String? = nil,
            safetyIdentifier: String? = nil
        ) {
            self.b64Json = b64Json
            self.createdAt = createdAt
            self.size = size
            self.quality = quality
            self.background = background
            self.outputFormat = outputFormat
            self.usage = usage
            self.model = model
            self.safetyIdentifier = safetyIdentifier
            self.type = .imageEditCompleted
        }

        private init(
            type: OpenAI.ImageEditCompletedEvent.TypeValue,
            b64Json: String,
            createdAt: Int64,
            size: OpenAI.ImageEditCompletedEvent.Size,
            quality: OpenAI.ImageEditCompletedEvent.Quality,
            background: OpenAI.ImageEditCompletedEvent.Background,
            outputFormat: OpenAI.ImageEditCompletedEvent.OutputFormat,
            usage: OpenAI.ImagesUsage,
            model: String?,
            safetyIdentifier: String?
        ) {
            self.type = type
            self.b64Json = b64Json
            self.createdAt = createdAt
            self.size = size
            self.quality = quality
            self.background = background
            self.outputFormat = outputFormat
            self.usage = usage
            self.model = model
            self.safetyIdentifier = safetyIdentifier
        }
    }
}

extension OpenAI.ImageEditCompletedEvent.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ImageEditCompletedEvent.Size.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1024x1024": ._1024X1024
            case "1024x1536": ._1024X1536
            case "1536x1024": ._1536X1024
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1024X1024: "1024x1024"
        case ._1024X1536: "1024x1536"
        case ._1536X1024: "1536x1024"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension OpenAI.ImageEditCompletedEvent.Size {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString && [.string("1024x1024"), .string("1024x1536"), .string("1536x1024"), .string("auto")].contains(json) {
                    return .choice(try OpenAI.ImageEditCompletedEvent.Size.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.ImageEditCompletedEvent.Size.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ImageEditCompletedEvent.Size {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1024X1024
        case _1024X1536
        case _1536X1024
        case auto
        case other(String)
    }
}

extension OpenAI.ImageEditCompletedEvent.Quality {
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

extension OpenAI.ImageEditCompletedEvent.Background {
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

extension OpenAI.ImageEditCompletedEvent.OutputFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "png": .png
            case "webp": .webp
            case "jpeg": .jpeg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .png: "png"
        case .webp: "webp"
        case .jpeg: "jpeg"
        case .other(let value): value
        }
    }
}

extension OpenAI.ImageEditCompletedEvent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageEditCompleted = "image_edit.completed"
    }
}

extension OpenAI.ImageEditCompletedEvent {
    public enum Size: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.ImageEditCompletedEvent.Size.Choice)
        case other(JSON)
    }
}

extension OpenAI.ImageEditCompletedEvent {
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

extension OpenAI.ImageEditCompletedEvent {
    public enum Background: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transparent
        case opaque
        case auto
        case other(String)
    }
}

extension OpenAI.ImageEditCompletedEvent {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case webp
        case jpeg
        case other(String)
    }
}
