public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeSeriesData: Hashable, Sendable, JSON.Coded {
        public var x: String
        public var y: Double

        public init(x: String, y: Double) {
            self.x = x
            self.y = y
        }
    }
}
