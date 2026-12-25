public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageRefParam: Hashable, Sendable, JSON.Coded {
        public var imageUrl: String?
        public var fileId: String?

        public init(imageUrl: String? = nil, fileId: String? = nil) {
            self.imageUrl = imageUrl
            self.fileId = fileId
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SvgParam: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var reasoning: OpenAI.SvgReasoningParam?

        public init(model: String? = nil, reasoning: OpenAI.SvgReasoningParam? = nil) {
            self.model = model
            self.reasoning = reasoning
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImagesResponse: Hashable, Sendable, JSON.Coded {
        public var created: Int64
        public var model: String?
        public var safetyIdentifier: String?
        public var data: [OpenAI.Image]?
        public var background: OpenAI.ImagesResponse.Background?
        public var outputFormat: OpenAI.ImagesResponse.OutputFormat?
        public var size: OpenAI.ImagesResponse.Size?
        public var quality: OpenAI.ImagesResponse.Quality?
        public var usage: OpenAI.ImageGenUsage?
        public var svgUsage: OpenAI.SvgUsage?

        public init(
            created: Int64,
            model: String? = nil,
            safetyIdentifier: String? = nil,
            data: [OpenAI.Image]? = nil,
            background: OpenAI.ImagesResponse.Background? = nil,
            outputFormat: OpenAI.ImagesResponse.OutputFormat? = nil,
            size: OpenAI.ImagesResponse.Size? = nil,
            quality: OpenAI.ImagesResponse.Quality? = nil,
            usage: OpenAI.ImageGenUsage? = nil,
            svgUsage: OpenAI.SvgUsage? = nil
        ) {
            self.created = created
            self.model = model
            self.safetyIdentifier = safetyIdentifier
            self.data = data
            self.background = background
            self.outputFormat = outputFormat
            self.size = size
            self.quality = quality
            self.usage = usage
            self.svgUsage = svgUsage
        }
    }
}

extension OpenAI.ImagesResponse.Size {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case _1024X1024
        case _1024X1536
        case _1536X1024
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "1024x1024": ._1024X1024
                case "1024x1536": ._1024X1536
                case "1536x1024": ._1536X1024
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case ._1024X1024: "1024x1024"
            case ._1024X1536: "1024x1536"
            case ._1536X1024: "1536x1024"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.ImagesResponse {
    public enum Background: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case transparent
        case opaque
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "transparent": .transparent
                case "opaque": .opaque
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .transparent: "transparent"
            case .opaque: "opaque"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.ImagesResponse {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case png
        case webp
        case jpeg
        case gif
        case svg
        case other(String)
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
        public var rawValue: String {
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
}

extension OpenAI.ImagesResponse {
    public enum Size: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.ImagesResponse.Size.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString && [.string("1024x1024"), .string("1024x1536"), .string("1536x1024")].contains(json) {
                        return .choice(try OpenAI.ImagesResponse.Size.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.ImagesResponse.Size.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.ImagesResponse {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case medium
        case high
        case xhigh
        case max
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "low": .low
                case "medium": .medium
                case "high": .high
                case "xhigh": .xhigh
                case "max": .max
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .xhigh: "xhigh"
            case .max: "max"
            case .other(let value): value
            }
        }
    }
}
