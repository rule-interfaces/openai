public import JSON
public import OpenAI_Types_1
public import OpenAI_Types_2
public import OpenAI_Types_3

extension OpenAI {
    public enum ComputerAction: Hashable, Sendable, JSON.Coded {
        indirect case clickParam(OpenAI.ClickParam)
        indirect case doubleClickAction(OpenAI.DoubleClickAction)
        indirect case dragParam(OpenAI.DragParam)
        indirect case keyPressAction(OpenAI.KeyPressAction)
        indirect case moveParam(OpenAI.MoveParam)
        indirect case screenshotParam(OpenAI.ScreenshotParam)
        indirect case scrollParam(OpenAI.ScrollParam)
        indirect case typeParam(OpenAI.TypeParam)
        indirect case waitParam(OpenAI.WaitParam)
        case other(JSON)
    }
}

extension OpenAI.ComputerAction {
    public static var coder: OpenAI.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("scroll") { return .scrollParam(try OpenAI.ScrollParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("click") { return .clickParam(try OpenAI.ClickParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("double_click") { return .doubleClickAction(try OpenAI.DoubleClickAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("move") { return .moveParam(try OpenAI.MoveParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("drag") { return .dragParam(try OpenAI.DragParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("keypress") { return .keyPressAction(try OpenAI.KeyPressAction.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("type") { return .typeParam(try OpenAI.TypeParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("screenshot") { return .screenshotParam(try OpenAI.ScreenshotParam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("wait") { return .waitParam(try OpenAI.WaitParam.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .clickParam(let value): try OpenAI.ClickParam.coder.json(value)
                case .doubleClickAction(let value): try OpenAI.DoubleClickAction.coder.json(value)
                case .dragParam(let value): try OpenAI.DragParam.coder.json(value)
                case .keyPressAction(let value): try OpenAI.KeyPressAction.coder.json(value)
                case .moveParam(let value): try OpenAI.MoveParam.coder.json(value)
                case .screenshotParam(let value): try OpenAI.ScreenshotParam.coder.json(value)
                case .scrollParam(let value): try OpenAI.ScrollParam.coder.json(value)
                case .typeParam(let value): try OpenAI.TypeParam.coder.json(value)
                case .waitParam(let value): try OpenAI.WaitParam.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
