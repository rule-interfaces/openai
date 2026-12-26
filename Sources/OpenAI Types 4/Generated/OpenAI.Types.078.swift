public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImageGenTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ImageGenTool.TypeValue
        public var model: OpenAI.ImageGenTool.Model?
        public var complexity: OpenAI.ImageGenTool.Complexity?
        public var quality: OpenAI.ImageGenTool.Quality?
        public var size: OpenAI.ImageGenTool.Size?
        public var outputFormat: OpenAI.ImageGenTool.OutputFormat?
        public var frameCount: Int64?
        public var frameDurationMs: Int64?
        public var svg: OpenAI.SvgParam?
        public var outputCompression: Int64?
        public var moderation: OpenAI.ImageGenTool.Moderation?
        public var background: OpenAI.ImageGenTool.Background?
        public var inputFidelity: OpenAI.ImageGenTool.InputFidelity?
        public var inputImageMask: OpenAI.ImageGenTool.InputImageMask?
        public var partialImages: Int64?
        public var action: OpenAI.ImageGenTool.Action?

        public init(
            model: OpenAI.ImageGenTool.Model? = nil,
            complexity: OpenAI.ImageGenTool.Complexity? = nil,
            quality: OpenAI.ImageGenTool.Quality? = nil,
            size: OpenAI.ImageGenTool.Size? = nil,
            outputFormat: OpenAI.ImageGenTool.OutputFormat? = nil,
            frameCount: Int64? = nil,
            frameDurationMs: Int64? = nil,
            svg: OpenAI.SvgParam? = nil,
            outputCompression: Int64? = nil,
            moderation: OpenAI.ImageGenTool.Moderation? = nil,
            background: OpenAI.ImageGenTool.Background? = nil,
            inputFidelity: OpenAI.ImageGenTool.InputFidelity? = nil,
            inputImageMask: OpenAI.ImageGenTool.InputImageMask? = nil,
            partialImages: Int64? = nil,
            action: OpenAI.ImageGenTool.Action? = nil
        ) {
            self.model = model
            self.complexity = complexity
            self.quality = quality
            self.size = size
            self.outputFormat = outputFormat
            self.frameCount = frameCount
            self.frameDurationMs = frameDurationMs
            self.svg = svg
            self.outputCompression = outputCompression
            self.moderation = moderation
            self.background = background
            self.inputFidelity = inputFidelity
            self.inputImageMask = inputImageMask
            self.partialImages = partialImages
            self.action = action
            self.type = .imageGeneration
        }

        private init(
            type: OpenAI.ImageGenTool.TypeValue,
            model: OpenAI.ImageGenTool.Model?,
            complexity: OpenAI.ImageGenTool.Complexity?,
            quality: OpenAI.ImageGenTool.Quality?,
            size: OpenAI.ImageGenTool.Size?,
            outputFormat: OpenAI.ImageGenTool.OutputFormat?,
            frameCount: Int64?,
            frameDurationMs: Int64?,
            svg: OpenAI.SvgParam?,
            outputCompression: Int64?,
            moderation: OpenAI.ImageGenTool.Moderation?,
            background: OpenAI.ImageGenTool.Background?,
            inputFidelity: OpenAI.ImageGenTool.InputFidelity?,
            inputImageMask: OpenAI.ImageGenTool.InputImageMask?,
            partialImages: Int64?,
            action: OpenAI.ImageGenTool.Action?
        ) {
            self.type = type
            self.model = model
            self.complexity = complexity
            self.quality = quality
            self.size = size
            self.outputFormat = outputFormat
            self.frameCount = frameCount
            self.frameDurationMs = frameDurationMs
            self.svg = svg
            self.outputCompression = outputCompression
            self.moderation = moderation
            self.background = background
            self.inputFidelity = inputFidelity
            self.inputImageMask = inputImageMask
            self.partialImages = partialImages
            self.action = action
        }
    }
}

extension OpenAI.ImageGenTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ImageGenTool.Model.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gpt-image-1": .gptImageminusOne
            case "gpt-image-1-mini": .gptImageminusOneMini
            case "gpt-image-2": .gptImage2
            case "gpt-image-2-2026-04-21": .gptImage220260421
            case "gpt-image-2.5-sunburst": .gptImage25Sunburst
            case "gpt-image-2.5-sunburst-2026-09-08": .gptImage25Sunburst20260908
            case "gpt-image-2.5-flare": .gptImage25Flare
            case "gpt-image-2.5-flare-2026-09-08": .gptImage25Flare20260908
            case "gpt-image-2.6-sunburst": .gptImage26Sunburst
            case "gpt-image-2.6-flare": .gptImage26Flare
            case "gpt-image-1.5": .gptImageminusOne5
            case "chatgpt-image-latest": .chatgptImageLatest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gptImageminusOne: "gpt-image-1"
        case .gptImageminusOneMini: "gpt-image-1-mini"
        case .gptImage2: "gpt-image-2"
        case .gptImage220260421: "gpt-image-2-2026-04-21"
        case .gptImage25Sunburst: "gpt-image-2.5-sunburst"
        case .gptImage25Sunburst20260908: "gpt-image-2.5-sunburst-2026-09-08"
        case .gptImage25Flare: "gpt-image-2.5-flare"
        case .gptImage25Flare20260908: "gpt-image-2.5-flare-2026-09-08"
        case .gptImage26Sunburst: "gpt-image-2.6-sunburst"
        case .gptImage26Flare: "gpt-image-2.6-flare"
        case .gptImageminusOne5: "gpt-image-1.5"
        case .chatgptImageLatest: "chatgpt-image-latest"
        case .other(let value): value
        }
    }
}

extension OpenAI.ImageGenTool.Model {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString
                    && [
                        .string("gpt-image-1"),
                        .string("gpt-image-1-mini"),
                        .string("gpt-image-2"),
                        .string("gpt-image-2-2026-04-21"),
                        .string("gpt-image-2.5-sunburst"),
                        .string("gpt-image-2.5-sunburst-2026-09-08"),
                        .string("gpt-image-2.5-flare"),
                        .string("gpt-image-2.5-flare-2026-09-08"),
                        .string("gpt-image-2.6-sunburst"),
                        .string("gpt-image-2.6-flare"),
                        .string("gpt-image-1.5"),
                        .string("chatgpt-image-latest"),
                    ].contains(json)
                {
                    return .choice(try OpenAI.ImageGenTool.Model.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.ImageGenTool.Model.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ImageGenTool.Model {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gptImageminusOne
        case gptImageminusOneMini
        case gptImage2
        case gptImage220260421
        case gptImage25Sunburst
        case gptImage25Sunburst20260908
        case gptImage25Flare
        case gptImage25Flare20260908
        case gptImage26Sunburst
        case gptImage26Flare
        case gptImageminusOne5
        case chatgptImageLatest
        case other(String)
    }
}

extension OpenAI.ImageGenTool.Complexity {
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

extension OpenAI.ImageGenTool.Quality {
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

extension OpenAI.ImageGenTool.Size.Choice {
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

extension OpenAI.ImageGenTool.Size {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString && [.string("1024x1024"), .string("1024x1536"), .string("1536x1024"), .string("auto")].contains(json) {
                    return .choice(try OpenAI.ImageGenTool.Size.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.ImageGenTool.Size.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.ImageGenTool.Size {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1024X1024
        case _1024X1536
        case _1536X1024
        case auto
        case other(String)
    }
}

extension OpenAI.ImageGenTool.OutputFormat {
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

extension OpenAI.ImageGenTool.Moderation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension OpenAI.ImageGenTool.Background {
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

extension OpenAI.ImageGenTool.InputFidelity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .low: "low"
        case .other(let value): value
        }
    }
}

extension OpenAI.ImageGenTool.Action {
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

extension OpenAI.ImageGenTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageGeneration = "image_generation"
    }
}

extension OpenAI.ImageGenTool {
    public enum Model: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.ImageGenTool.Model.Choice)
        case other(JSON)
    }
}

extension OpenAI.ImageGenTool {
    public enum Complexity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case other(String)
    }
}

extension OpenAI.ImageGenTool {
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

extension OpenAI.ImageGenTool {
    public enum Size: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.ImageGenTool.Size.Choice)
        case other(JSON)
    }
}

extension OpenAI.ImageGenTool {
    public enum OutputFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case png
        case webp
        case jpeg
        case gif
        case svg
        case other(String)
    }
}

extension OpenAI.ImageGenTool {
    public enum Moderation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case low
        case other(String)
    }
}

extension OpenAI.ImageGenTool {
    public enum Background: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case transparent
        case opaque
        case auto
        case other(String)
    }
}

extension OpenAI.ImageGenTool {
    public enum InputFidelity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case low
        case other(String)
    }
}

extension OpenAI.ImageGenTool {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InputImageMask: Hashable, Sendable, JSON.Coded {
        public var imageUrl: String?
        public var fileId: String?

        public init(imageUrl: String? = nil, fileId: String? = nil) {
            self.imageUrl = imageUrl
            self.fileId = fileId
        }
    }
}

extension OpenAI.ImageGenTool {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generate
        case edit
        case auto
        case other(String)
    }
}
