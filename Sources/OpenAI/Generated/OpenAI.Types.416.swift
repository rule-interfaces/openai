public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FineTuneDPOHyperparameters: Hashable, Sendable, JSON.Coded {
        public var beta: OpenAI.FineTuneDPOHyperparameters.Beta?
        public var batchSize: OpenAI.FineTuneDPOHyperparameters.BatchSize?
        public var learningRateMultiplier: OpenAI.FineTuneDPOHyperparameters.LearningRateMultiplier?
        public var nEpochs: OpenAI.FineTuneDPOHyperparameters.NEpochs?

        public init(
            beta: OpenAI.FineTuneDPOHyperparameters.Beta? = nil,
            batchSize: OpenAI.FineTuneDPOHyperparameters.BatchSize? = nil,
            learningRateMultiplier: OpenAI.FineTuneDPOHyperparameters.LearningRateMultiplier? = nil,
            nEpochs: OpenAI.FineTuneDPOHyperparameters.NEpochs? = nil
        ) {
            self.beta = beta
            self.batchSize = batchSize
            self.learningRateMultiplier = learningRateMultiplier
            self.nEpochs = nEpochs
        }
    }
}

extension OpenAI.FineTuneDPOHyperparameters {
    public enum Beta: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case number(Double)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                    if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .auto(let value): try String.coder.json(value)
                    case .number(let value): try Double.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.FineTuneDPOHyperparameters {
    public enum BatchSize: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case integer(Int64)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                    if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .auto(let value): try String.coder.json(value)
                    case .integer(let value): try Int64.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.FineTuneDPOHyperparameters {
    public enum LearningRateMultiplier: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case number(Double)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                    if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .auto(let value): try String.coder.json(value)
                    case .number(let value): try Double.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension OpenAI.FineTuneDPOHyperparameters {
    public enum NEpochs: Hashable, Sendable, JSON.Coded {
        indirect case auto(String)
        indirect case integer(Int64)
        case other(JSON)
        public static var coder: OpenAI.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isString && [.string("auto")].contains(json) { return .auto(try String.coder.parse(json: json)) }
                    if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .auto(let value): try String.coder.json(value)
                    case .integer(let value): try Int64.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}
