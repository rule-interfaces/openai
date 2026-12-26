public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaCoordParam: Hashable, Sendable, JSON.Coded {
        public var x: Int64
        public var y: Int64

        public init(x: Int64, y: Int64) {
            self.x = x
            self.y = y
        }
    }
}
