public import JSON
public import JSON_Macros

extension OpenAI {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BetaVideoCropParam: Hashable, Sendable, JSON.Coded {
        public var width: Int64
        public var height: Int64
        public var x: Int64
        public var y: Int64

        public init(width: Int64, height: Int64, x: Int64, y: Int64) {
            self.width = width
            self.height = height
            self.x = x
            self.y = y
        }
    }
}
