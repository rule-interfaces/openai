public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension OpenAI.API.Images {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Edits: Edits.Interface, Sendable {
        public protocol Interface {
            func create(_ request: OpenAI.API.Images.Edits.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ImagesResponse
        }
    }
}

extension OpenAI.API.Images.Edits: HTTP.Interface {}

extension OpenAI.API.Images.Edits.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/images/edits"
        HTTP.Body.json(OpenAI.API.Images.Edits.Request.Create.self)
    }
}

extension OpenAI.API.Images.Edits {
    public enum Request {}
}

extension OpenAI.API.Images.Edits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public var frameCount: Int64?
        public var frameDurationMs: Int64?
        public var complexity: OpenAI.API.Images.Edits.Request.Create.Complexity?
        public var model: OpenAI.API.Images.Edits.Request.Create.Model?
        public var images: [OpenAI.ImageRefParam]?
        public var previousRequestId: String?
        public var store: Bool?
        public var encryptedEditState: String?
        public var mask: OpenAI.ImageRefParam?
        public var markup: OpenAI.ImageRefParam?
        public var n: Int64?
        public var quality: OpenAI.API.Images.Edits.Request.Create.Quality?
        public var inputFidelity: OpenAI.API.Images.Edits.Request.Create.InputFidelity?
        public var size: OpenAI.API.Images.Edits.Request.Create.Size?
        public var safetyIdentifier: String?
        public var user: String?
        public var outputFormat: OpenAI.API.Images.Edits.Request.Create.OutputFormat?
        public var svg: OpenAI.SvgParam?
        public var outputCompression: Int64?
        public var moderation: OpenAI.API.Images.Edits.Request.Create.Moderation?
        public var background: OpenAI.API.Images.Edits.Request.Create.Background?
        public var stream: Bool?
        public var partialImages: Int64?

        public init(
            prompt: String,
            frameCount: Int64? = nil,
            frameDurationMs: Int64? = nil,
            complexity: OpenAI.API.Images.Edits.Request.Create.Complexity? = nil,
            model: OpenAI.API.Images.Edits.Request.Create.Model? = nil,
            images: [OpenAI.ImageRefParam]? = nil,
            previousRequestId: String? = nil,
            store: Bool? = nil,
            encryptedEditState: String? = nil,
            mask: OpenAI.ImageRefParam? = nil,
            markup: OpenAI.ImageRefParam? = nil,
            n: Int64? = nil,
            quality: OpenAI.API.Images.Edits.Request.Create.Quality? = nil,
            inputFidelity: OpenAI.API.Images.Edits.Request.Create.InputFidelity? = nil,
            size: OpenAI.API.Images.Edits.Request.Create.Size? = nil,
            safetyIdentifier: String? = nil,
            user: String? = nil,
            outputFormat: OpenAI.API.Images.Edits.Request.Create.OutputFormat? = nil,
            svg: OpenAI.SvgParam? = nil,
            outputCompression: Int64? = nil,
            moderation: OpenAI.API.Images.Edits.Request.Create.Moderation? = nil,
            background: OpenAI.API.Images.Edits.Request.Create.Background? = nil,
            stream: Bool? = nil,
            partialImages: Int64? = nil
        ) {
            self.prompt = prompt
            self.frameCount = frameCount
            self.frameDurationMs = frameDurationMs
            self.complexity = complexity
            self.model = model
            self.images = images
            self.previousRequestId = previousRequestId
            self.store = store
            self.encryptedEditState = encryptedEditState
            self.mask = mask
            self.markup = markup
            self.n = n
            self.quality = quality
            self.inputFidelity = inputFidelity
            self.size = size
            self.safetyIdentifier = safetyIdentifier
            self.user = user
            self.outputFormat = outputFormat
            self.svg = svg
            self.outputCompression = outputCompression
            self.moderation = moderation
            self.background = background
            self.stream = stream
            self.partialImages = partialImages
        }
    }
}

extension OpenAI.API.Images.Edits.Request.Create.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case gptImageminusOne5
        case gptImage2
        case gptImage220260421
        case gptImage25Sunburst
        case gptImage25Sunburst20260908
        case gptImage25Flare
        case gptImage25Flare20260908
        case gptImage26Sunburst
        case gptImage26Flare
        case gptImageminusOne
        case gptImageminusOneMini
        case chatgptImageLatest
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "gpt-image-1.5": .gptImageminusOne5
                case "gpt-image-2": .gptImage2
                case "gpt-image-2-2026-04-21": .gptImage220260421
                case "gpt-image-2.5-sunburst": .gptImage25Sunburst
                case "gpt-image-2.5-sunburst-2026-09-08": .gptImage25Sunburst20260908
                case "gpt-image-2.5-flare": .gptImage25Flare
                case "gpt-image-2.5-flare-2026-09-08": .gptImage25Flare20260908
                case "gpt-image-2.6-sunburst": .gptImage26Sunburst
                case "gpt-image-2.6-flare": .gptImage26Flare
                case "gpt-image-1": .gptImageminusOne
                case "gpt-image-1-mini": .gptImageminusOneMini
                case "chatgpt-image-latest": .chatgptImageLatest
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .gptImageminusOne5: "gpt-image-1.5"
            case .gptImage2: "gpt-image-2"
            case .gptImage220260421: "gpt-image-2-2026-04-21"
            case .gptImage25Sunburst: "gpt-image-2.5-sunburst"
            case .gptImage25Sunburst20260908: "gpt-image-2.5-sunburst-2026-09-08"
            case .gptImage25Flare: "gpt-image-2.5-flare"
            case .gptImage25Flare20260908: "gpt-image-2.5-flare-2026-09-08"
            case .gptImage26Sunburst: "gpt-image-2.6-sunburst"
            case .gptImage26Flare: "gpt-image-2.6-flare"
            case .gptImageminusOne: "gpt-image-1"
            case .gptImageminusOneMini: "gpt-image-1-mini"
            case .chatgptImageLatest: "chatgpt-image-latest"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Images.Edits.Request.Create.Size {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case _1024X1024
        case _1536X1024
        case _1024X1536
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "1024x1024": ._1024X1024
                case "1536x1024": ._1536X1024
                case "1024x1536": ._1024X1536
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case ._1024X1024: "1024x1024"
            case ._1536X1024: "1536x1024"
            case ._1024X1536: "1024x1536"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Images.Edits.Request.Create {
    public enum Complexity: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case medium
        case high
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "low": .low
                case "medium": .medium
                case "high": .high
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .low: "low"
            case .medium: "medium"
            case .high: "high"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Images.Edits.Request.Create {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.API.Images.Edits.Request.Create.Model.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString
                        && [
                            .string("gpt-image-1.5"), .string("gpt-image-2"), .string("gpt-image-2-2026-04-21"), .string("gpt-image-2.5-sunburst"), .string("gpt-image-2.5-sunburst-2026-09-08"),
                            .string("gpt-image-2.5-flare"), .string("gpt-image-2.5-flare-2026-09-08"), .string("gpt-image-2.6-sunburst"), .string("gpt-image-2.6-flare"), .string("gpt-image-1"),
                            .string("gpt-image-1-mini"), .string("chatgpt-image-latest"),
                        ].contains(json)
                    {
                        return .choice(try OpenAI.API.Images.Edits.Request.Create.Model.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.API.Images.Edits.Request.Create.Model.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Images.Edits.Request.Create {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case medium
        case high
        case xhigh
        case max
        case auto
        case other(String)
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
        public var rawValue: String {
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
}

extension OpenAI.API.Images.Edits.Request.Create {
    public enum InputFidelity: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case high
        case low
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "high": .high
                case "low": .low
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .high: "high"
            case .low: "low"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Images.Edits.Request.Create {
    public enum Size: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.API.Images.Edits.Request.Create.Size.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString && [.string("auto"), .string("1024x1024"), .string("1536x1024"), .string("1024x1536")].contains(json) {
                        return .choice(try OpenAI.API.Images.Edits.Request.Create.Size.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.API.Images.Edits.Request.Create.Size.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.API.Images.Edits.Request.Create {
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

extension OpenAI.API.Images.Edits.Request.Create {
    public enum Moderation: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case low
        case auto
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "low": .low
                case "auto": .auto
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .low: "low"
            case .auto: "auto"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI.API.Images.Edits.Request.Create {
    public enum Background: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case transparent
        case opaque
        case auto
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "transparent": .transparent
                case "opaque": .opaque
                case "auto": .auto
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .transparent: "transparent"
            case .opaque: "opaque"
            case .auto: "auto"
            case .other(let value): value
            }
        }
    }
}
