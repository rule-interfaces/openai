public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ComputerScreenshotResource: Hashable, Sendable, JSON.Coded {
        public let type: OpenAI.ComputerScreenshotResource.TypeValue
        public var imageUrl: String

        public init(imageUrl: String) {
            self.imageUrl = imageUrl
            self.type = .computerScreenshot
        }

        private init(type: OpenAI.ComputerScreenshotResource.TypeValue, imageUrl: String) {
            self.type = type
            self.imageUrl = imageUrl
        }
    }
}

extension OpenAI.ComputerScreenshotResource.TypeValue {
    public var description: String { rawValue }
}

extension OpenAI.ComputerScreenshotResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case computerScreenshot = "computer_screenshot"
    }
}
