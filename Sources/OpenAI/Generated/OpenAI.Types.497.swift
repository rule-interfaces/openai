public import JSON
public import JSON_Macros

extension OpenAI {
    public enum ReturnedInputContent: Hashable, Sendable, JSON.Coded {
        indirect case inputTextContent(OpenAI.InputTextContent)
        indirect case inputImageContent(OpenAI.InputImageContent)
        indirect case inputFileContent(OpenAI.InputFileContent)
        indirect case inputAudioContent(OpenAI.InputAudioContent)
        indirect case inputVideoReference(OpenAI.InputVideoReference)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("input_text") { return .inputTextContent(try OpenAI.InputTextContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_image") { return .inputImageContent(try OpenAI.InputImageContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_video_reference") { return .inputVideoReference(try OpenAI.InputVideoReference.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_file") { return .inputFileContent(try OpenAI.InputFileContent.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("input_audio") { return .inputAudioContent(try OpenAI.InputAudioContent.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .inputTextContent(let value): try OpenAI.InputTextContent.coder.json(value)
                    case .inputImageContent(let value): try OpenAI.InputImageContent.coder.json(value)
                    case .inputFileContent(let value): try OpenAI.InputFileContent.coder.json(value)
                    case .inputAudioContent(let value): try OpenAI.InputAudioContent.coder.json(value)
                    case .inputVideoReference(let value): try OpenAI.InputVideoReference.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VideoFrameOptions: Hashable, Sendable, JSON.Coded {
        public var fps: Double
        public var size: OpenAI.VideoDimensions?
        public var crop: OpenAI.VideoCrop?

        public init(fps: Double, size: OpenAI.VideoDimensions? = nil, crop: OpenAI.VideoCrop? = nil) {
            self.fps = fps
            self.size = size
            self.crop = crop
        }
    }
}
