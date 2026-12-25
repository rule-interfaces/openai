public import JSON

extension OpenAI {
    public enum BetaComputerAction: Hashable, Sendable, JSON.Coded {
        indirect case betaClickParam(OpenAI.BetaClickParam)
        indirect case betaDoubleClickAction(OpenAI.BetaDoubleClickAction)
        indirect case betaDragParam(OpenAI.BetaDragParam)
        indirect case betaKeyPressAction(OpenAI.BetaKeyPressAction)
        indirect case betaMoveParam(OpenAI.BetaMoveParam)
        indirect case betaScreenshotParam(OpenAI.BetaScreenshotParam)
        indirect case betaScrollParam(OpenAI.BetaScrollParam)
        indirect case betaTypeParam(OpenAI.BetaTypeParam)
        indirect case betaWaitParam(OpenAI.BetaWaitParam)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("scroll") { return .betaScrollParam(try OpenAI.BetaScrollParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("click") { return .betaClickParam(try OpenAI.BetaClickParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("double_click") { return .betaDoubleClickAction(try OpenAI.BetaDoubleClickAction.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("move") { return .betaMoveParam(try OpenAI.BetaMoveParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("drag") { return .betaDragParam(try OpenAI.BetaDragParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("keypress") { return .betaKeyPressAction(try OpenAI.BetaKeyPressAction.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("type") { return .betaTypeParam(try OpenAI.BetaTypeParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("screenshot") { return .betaScreenshotParam(try OpenAI.BetaScreenshotParam.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("wait") { return .betaWaitParam(try OpenAI.BetaWaitParam.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .betaClickParam(let value): try OpenAI.BetaClickParam.coder.json(value)
                    case .betaDoubleClickAction(let value): try OpenAI.BetaDoubleClickAction.coder.json(value)
                    case .betaDragParam(let value): try OpenAI.BetaDragParam.coder.json(value)
                    case .betaKeyPressAction(let value): try OpenAI.BetaKeyPressAction.coder.json(value)
                    case .betaMoveParam(let value): try OpenAI.BetaMoveParam.coder.json(value)
                    case .betaScreenshotParam(let value): try OpenAI.BetaScreenshotParam.coder.json(value)
                    case .betaScrollParam(let value): try OpenAI.BetaScrollParam.coder.json(value)
                    case .betaTypeParam(let value): try OpenAI.BetaTypeParam.coder.json(value)
                    case .betaWaitParam(let value): try OpenAI.BetaWaitParam.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
