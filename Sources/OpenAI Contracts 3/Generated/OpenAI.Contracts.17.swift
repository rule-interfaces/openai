public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import OpenAI_Types
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_4

extension OpenAIContracts3.Images {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Generations: Generations.Interface, Sendable {
        public protocol Interface {
            func createStream(_ request: OpenAIContracts3.Images.Generations.Request.Create) async throws(OpenAI.Failure) -> HTTP.Stream<OpenAI.ImageGenStreamEvent, OpenAI.Failure>
            func create(_ request: OpenAIContracts3.Images.Generations.Request.Create) async throws(OpenAI.Failure) -> OpenAI.ImagesResponse
        }
    }
}

extension OpenAIContracts3.Images.Generations: HTTP.Interface {}

extension OpenAIContracts3.Images.Generations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/images/generations"
        HTTP.Body.json(OpenAIContracts3.Images.Generations.Request.Create.self, marking: "stream", as: false)
    }
}

extension OpenAIContracts3.Images.Generations.CreateStream: HTTP.Streaming {
    public typealias Part = OpenAI.ImageGenStreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/images/generations"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(OpenAIContracts3.Images.Generations.Request.Create.self, marking: "stream", as: true)
    }

    public static var stream: HTTP.Reply.Stream { .init(.events) }
}

extension OpenAIContracts3.Images.Generations {
    public enum Request {}
}

extension OpenAIContracts3.Images.Generations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var prompt: String
        public var model: OpenAIContracts3.Images.Generations.Request.Create.Model
        public var frameCount: Int64?
        public var frameDurationMs: Int64?
        public var complexity: OpenAIContracts3.Images.Generations.Request.Create.Complexity?
        public var svg: OpenAI.Svg?
        public var n: Int64?
        public var quality: OpenAIContracts3.Images.Generations.Request.Create.Quality?
        public var responseFormat: OpenAIContracts3.Images.Generations.Request.Create.ResponseFormat?
        public var outputFormat: OpenAIContracts3.Images.Generations.Request.Create.OutputFormat?
        public var outputCompression: Int64?
        public var partialImages: Int64?
        public var size: OpenAIContracts3.Images.Generations.Request.Create.Size?
        public var moderation: OpenAIContracts3.Images.Generations.Request.Create.Moderation?
        public var background: OpenAIContracts3.Images.Generations.Request.Create.Background?
        public var style: OpenAIContracts3.Images.Generations.Request.Create.Style?
        public var safetyIdentifier: String?
        public var user: String?

        public init(
            prompt: String,
            model: OpenAIContracts3.Images.Generations.Request.Create.Model,
            frameCount: Int64? = nil,
            frameDurationMs: Int64? = nil,
            complexity: OpenAIContracts3.Images.Generations.Request.Create.Complexity? = nil,
            svg: OpenAI.Svg? = nil,
            n: Int64? = nil,
            quality: OpenAIContracts3.Images.Generations.Request.Create.Quality? = nil,
            responseFormat: OpenAIContracts3.Images.Generations.Request.Create.ResponseFormat? = nil,
            outputFormat: OpenAIContracts3.Images.Generations.Request.Create.OutputFormat? = nil,
            outputCompression: Int64? = nil,
            partialImages: Int64? = nil,
            size: OpenAIContracts3.Images.Generations.Request.Create.Size? = nil,
            moderation: OpenAIContracts3.Images.Generations.Request.Create.Moderation? = nil,
            background: OpenAIContracts3.Images.Generations.Request.Create.Background? = nil,
            style: OpenAIContracts3.Images.Generations.Request.Create.Style? = nil,
            safetyIdentifier: String? = nil,
            user: String? = nil
        ) {
            self.prompt = prompt
            self.model = model
            self.frameCount = frameCount
            self.frameDurationMs = frameDurationMs
            self.complexity = complexity
            self.svg = svg
            self.n = n
            self.quality = quality
            self.responseFormat = responseFormat
            self.outputFormat = outputFormat
            self.outputCompression = outputCompression
            self.partialImages = partialImages
            self.size = size
            self.moderation = moderation
            self.background = background
            self.style = style
            self.safetyIdentifier = safetyIdentifier
            self.user = user
        }
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create.Complexity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create.Model.Choice {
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
            case "dall-e-2": .dallE2
            case "dall-e-3": .dallE3
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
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
        case .dallE2: "dall-e-2"
        case .dallE3: "dall-e-3"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create.Model {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("gpt-image-1.5"),
                        .string("gpt-image-2"),
                        .string("gpt-image-2-2026-04-21"),
                        .string("gpt-image-2.5-sunburst"),
                        .string("gpt-image-2.5-sunburst-2026-09-08"),
                        .string("gpt-image-2.5-flare"),
                        .string("gpt-image-2.5-flare-2026-09-08"),
                        .string("gpt-image-2.6-sunburst"),
                        .string("gpt-image-2.6-flare"),
                        .string("gpt-image-1"),
                        .string("gpt-image-1-mini"),
                        .string("chatgpt-image-latest"),
                        .string("dall-e-2"),
                        .string("dall-e-3"),
                    ].contains(json)
                {
                    return .choice(try OpenAIContracts3.Images.Generations.Request.Create.Model.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAIContracts3.Images.Generations.Request.Create.Model.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
        case dallE2
        case dallE3
        case other(String)
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create.Quality {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "xhigh": .xhigh
            case "max": .max
            case "auto": .auto
            case "standard": .standard
            case "hd": .hd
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
        case .standard: "standard"
        case .hd: "hd"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create.ResponseFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "url": .url
            case "b64_json": .b64Json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .url: "url"
        case .b64Json: "b64_json"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create.OutputFormat {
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

extension OpenAIContracts3.Images.Generations.Request.Create.Size.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "1024x1024": ._1024X1024
            case "1536x1024": ._1536X1024
            case "1024x1536": ._1024X1536
            case "256x256": ._256X256
            case "512x512": ._512X512
            case "1792x1024": ._1792X1024
            case "1024x1792": ._1024X1792
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case ._1024X1024: "1024x1024"
        case ._1536X1024: "1536x1024"
        case ._1024X1536: "1024x1536"
        case ._256X256: "256x256"
        case ._512X512: "512x512"
        case ._1792X1024: "1792x1024"
        case ._1024X1792: "1024x1792"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create.Size {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("auto"),
                        .string("1024x1024"),
                        .string("1536x1024"),
                        .string("1024x1536"),
                        .string("256x256"),
                        .string("512x512"),
                        .string("1792x1024"),
                        .string("1024x1792"),
                    ].contains(json)
                {
                    return .choice(try OpenAIContracts3.Images.Generations.Request.Create.Size.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAIContracts3.Images.Generations.Request.Create.Size.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create.Size {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case _1024X1024
        case _1536X1024
        case _1024X1536
        case _256X256
        case _512X512
        case _1792X1024
        case _1024X1792
        case other(String)
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create.Moderation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "auto": .auto
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .auto: "auto"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create.Background {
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

extension OpenAIContracts3.Images.Generations.Request.Create.Style {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "vivid": .vivid
            case "natural": .natural
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .vivid: "vivid"
        case .natural: "natural"
        case .other(let value): value
        }
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create {
    public enum Complexity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAIContracts3.Images.Generations.Request.Create.Model.Choice)
        case other(JSON)
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create {
    public enum Quality: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case xhigh
        case max
        case auto
        case standard
        case hd
        case other(String)
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create {
    public enum ResponseFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case url
        case b64Json
        case other(String)
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case webp
        case jpeg
        case gif
        case svg
        case other(String)
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create {
    public enum Size: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAIContracts3.Images.Generations.Request.Create.Size.Choice)
        case other(JSON)
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create {
    public enum Moderation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case auto
        case other(String)
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create {
    public enum Background: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transparent
        case opaque
        case auto
        case other(String)
    }
}

extension OpenAIContracts3.Images.Generations.Request.Create {
    public enum Style: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case vivid
        case natural
        case other(String)
    }
}
