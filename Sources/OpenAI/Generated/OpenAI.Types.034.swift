public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAssistantResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var deleted: Bool
        public var object: String

        public init(id: String, deleted: Bool, object: String) {
            self.id = id
            self.deleted = deleted
            self.object = object
        }
    }
}

extension OpenAI {
    public enum VoiceIdsShared: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case choice(OpenAI.VoiceIdsShared.Choice)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString { return .text(try String.coder.parse(json: json)) }
                    if json.isString
                        && [
                            .string("alloy"), .string("ash"), .string("ballad"), .string("coral"), .string("echo"), .string("sage"), .string("shimmer"), .string("verse"), .string("marin"),
                            .string("cedar"),
                        ].contains(json)
                    {
                        return .choice(try OpenAI.VoiceIdsShared.Choice.coder.parse(json: json))
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .text(let value): try String.coder.json(value)
                    case .choice(let value): try OpenAI.VoiceIdsShared.Choice.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.VoiceIdsShared {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case alloy
        case ash
        case ballad
        case coral
        case echo
        case sage
        case shimmer
        case verse
        case marin
        case cedar
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "alloy": .alloy
                case "ash": .ash
                case "ballad": .ballad
                case "coral": .coral
                case "echo": .echo
                case "sage": .sage
                case "shimmer": .shimmer
                case "verse": .verse
                case "marin": .marin
                case "cedar": .cedar
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .alloy: "alloy"
            case .ash: "ash"
            case .ballad: "ballad"
            case .coral: "coral"
            case .echo: "echo"
            case .sage: "sage"
            case .shimmer: "shimmer"
            case .verse: "verse"
            case .marin: "marin"
            case .cedar: "cedar"
            case .other(let value): value
            }
        }
    }
}
