public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpToolRefParam: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var serverLabel: String
        public var name: String?

        public init(type: String, serverLabel: String, name: String? = nil) {
            self.type = type
            self.serverLabel = serverLabel
            self.name = name
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostedToolRefParam: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.HostedToolRefParam.TypeValue

        public init(type: OpenAI.HostedToolRefParam.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.HostedToolRefParam {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case codeInterpreter
        case programmaticToolCalling
        case clock
        case toolSearch
        case fileSearch
        case webSearch
        case webSearchPreview
        case webSearchPreview20250311
        case webSearch20250826
        case imageGeneration
        case computer
        case computerUsePreview
        case shell
        case applyPatch
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "code_interpreter": .codeInterpreter
                case "programmatic_tool_calling": .programmaticToolCalling
                case "clock": .clock
                case "tool_search": .toolSearch
                case "file_search": .fileSearch
                case "web_search": .webSearch
                case "web_search_preview": .webSearchPreview
                case "web_search_preview_2025_03_11": .webSearchPreview20250311
                case "web_search_2025_08_26": .webSearch20250826
                case "image_generation": .imageGeneration
                case "computer": .computer
                case "computer_use_preview": .computerUsePreview
                case "shell": .shell
                case "apply_patch": .applyPatch
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .codeInterpreter: "code_interpreter"
            case .programmaticToolCalling: "programmatic_tool_calling"
            case .clock: "clock"
            case .toolSearch: "tool_search"
            case .fileSearch: "file_search"
            case .webSearch: "web_search"
            case .webSearchPreview: "web_search_preview"
            case .webSearchPreview20250311: "web_search_preview_2025_03_11"
            case .webSearch20250826: "web_search_2025_08_26"
            case .imageGeneration: "image_generation"
            case .computer: "computer"
            case .computerUsePreview: "computer_use_preview"
            case .shell: "shell"
            case .applyPatch: "apply_patch"
            case .other(let value): value
            }
        }
    }
}
