public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerUsePreviewTool: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ComputerUsePreviewTool.TypeValue
        public var environment: OpenAI.ComputerUsePreviewTool.Environment
        public var displayWidth: Int64
        public var displayHeight: Int64

        public init(environment: OpenAI.ComputerUsePreviewTool.Environment, displayWidth: Int64, displayHeight: Int64) {
            self.environment = environment
            self.displayWidth = displayWidth
            self.displayHeight = displayHeight
            self.type = .computerUsePreview
        }

        private init(type: OpenAI.ComputerUsePreviewTool.TypeValue, environment: OpenAI.ComputerUsePreviewTool.Environment, displayWidth: Int64, displayHeight: Int64) {
            self.type = type
            self.environment = environment
            self.displayWidth = displayWidth
            self.displayHeight = displayHeight
        }
    }
}

extension OpenAI.ComputerUsePreviewTool.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ComputerUsePreviewTool.Environment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "windows": .windows
            case "mac": .mac
            case "linux": .linux
            case "ubuntu": .ubuntu
            case "browser": .browser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "windows"
        case .mac: "mac"
        case .linux: "linux"
        case .ubuntu: "ubuntu"
        case .browser: "browser"
        case .other(let value): value
        }
    }
}

extension OpenAI.ComputerUsePreviewTool {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerUsePreview = "computer_use_preview"
    }
}

extension OpenAI.ComputerUsePreviewTool {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case mac
        case linux
        case ubuntu
        case browser
        case other(String)
    }
}
