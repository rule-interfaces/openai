public import JSON
public import JSON_Macros
public import OpenAI_Types_1

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToolChoiceTypes: Hashable, Sendable, JSON.Coded {
        public var type: OpenAI.ToolChoiceTypes.TypeValue

        public init(type: OpenAI.ToolChoiceTypes.TypeValue) {
            self.type = type
        }
    }
}

extension OpenAI.ToolChoiceTypes.TypeValue {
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

    public var rawValue: String { description }

    public var description: String {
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

extension OpenAI.ToolChoiceTypes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fileSearch
        case webSearchPreview
        case computer
        case computerUsePreview
        case computerUse
        case webSearchPreview20250311
        case imageGeneration
        case codeInterpreter
        case other(String)
    }
}
