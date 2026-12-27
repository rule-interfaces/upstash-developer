public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeSeriesWithId: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var dataPoints: [Upstash.Developer.TimeSeriesData]?

        public init(id: String? = nil, dataPoints: [Upstash.Developer.TimeSeriesData]? = nil) {
            self.id = id
            self.dataPoints = dataPoints
        }
    }
}
