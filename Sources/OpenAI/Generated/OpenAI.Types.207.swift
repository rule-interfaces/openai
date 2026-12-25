public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceAllowed: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var mode: OpenAI.ToolChoiceAllowed.Mode
        public var tools: [JSON]

        public init(type: String, mode: OpenAI.ToolChoiceAllowed.Mode, tools: [JSON]) {
            self.type = type
            self.mode = mode
            self.tools = tools
        }
    }
}

extension OpenAI.ToolChoiceAllowed {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case auto
        case required
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "auto": .auto
                case "required": .required
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .auto: "auto"
            case .required: "required"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceTypes: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.ToolChoiceTypes.TypeValue

        public init(type: OpenAI.ToolChoiceTypes.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.ToolChoiceTypes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case fileSearch
        case webSearchPreview
        case computer
        case computerUsePreview
        case computerUse
        case webSearchPreview20250311
        case imageGeneration
        case codeInterpreter
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "file_search": .fileSearch
                case "web_search_preview": .webSearchPreview
                case "computer": .computer
                case "computer_use_preview": .computerUsePreview
                case "computer_use": .computerUse
                case "web_search_preview_2025_03_11": .webSearchPreview20250311
                case "image_generation": .imageGeneration
                case "code_interpreter": .codeInterpreter
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .fileSearch: "file_search"
            case .webSearchPreview: "web_search_preview"
            case .computer: "computer"
            case .computerUsePreview: "computer_use_preview"
            case .computerUse: "computer_use"
            case .webSearchPreview20250311: "web_search_preview_2025_03_11"
            case .imageGeneration: "image_generation"
            case .codeInterpreter: "code_interpreter"
            case .other(let value): value
            }
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceCustom: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var name: String

        public init(type: String, name: String) {
            self.type = type
            self.name = name
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpecificProgrammaticToolCallingParam: Hashable, Sendable, JSON.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
