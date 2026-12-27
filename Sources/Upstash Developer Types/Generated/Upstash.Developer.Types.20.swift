public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommandCount: Hashable, Sendable, JSON.Coded {
        public var metricIdentifier: String?
        public var dataPoints: [Upstash.Developer.TimeSeriesData]?

        public init(metricIdentifier: String? = nil, dataPoints: [Upstash.Developer.TimeSeriesData]? = nil) {
            self.metricIdentifier = metricIdentifier
            self.dataPoints = dataPoints
        }
    }
}
