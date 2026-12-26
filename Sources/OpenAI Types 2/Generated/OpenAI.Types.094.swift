public import JSON
public import OpenAI_Types_1

extension OpenAI {
    public enum VideoModel: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.VideoModel.Choice)
        case other(JSON)
    }
}

extension OpenAI.VideoModel.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sora-2": .sora2
            case "sora-2-pro": .sora2Pro
            case "sora-2-2025-10-06": .sora22025MinusOne006
            case "sora-2-pro-2025-10-06": .sora2Pro2025MinusOne006
            case "sora-2-2025-12-08": .sora22025MinusOne208
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sora2: "sora-2"
        case .sora2Pro: "sora-2-pro"
        case .sora22025MinusOne006: "sora-2-2025-10-06"
        case .sora2Pro2025MinusOne006: "sora-2-pro-2025-10-06"
        case .sora22025MinusOne208: "sora-2-2025-12-08"
        case .other(let value): value
        }
    }
}

extension OpenAI.VideoModel {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isString && [.string("sora-2"), .string("sora-2-pro"), .string("sora-2-2025-10-06"), .string("sora-2-pro-2025-10-06"), .string("sora-2-2025-12-08")].contains(json) {
                    return .choice(try OpenAI.VideoModel.Choice.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .choice(let value): try OpenAI.VideoModel.Choice.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension OpenAI.VideoModel {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sora2
        case sora2Pro
        case sora22025MinusOne006
        case sora2Pro2025MinusOne006
        case sora22025MinusOne208
        case other(String)
    }
}
