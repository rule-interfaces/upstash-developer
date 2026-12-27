public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseInsights: Hashable, Sendable, JSON.Coded {
        public var groups: [Upstash.Developer.InsightGroup]?
        public var metrics: [String: [String: [Upstash.Developer.InsightPoint]]]?
        public var comparisonWindow: String?
        public var comparison: [String: [String: Upstash.Developer.DatabaseInsights.Comparison]]?
        public var counters: [String: Upstash.Developer.DatabaseInsights.Counters]?
        public var anomalies: [String: [Upstash.Developer.InsightAnomaly]]?

        public init(
            groups: [Upstash.Developer.InsightGroup]? = nil,
            metrics: [String: [String: [Upstash.Developer.InsightPoint]]]? = nil,
            comparisonWindow: String? = nil,
            comparison: [String: [String: Upstash.Developer.DatabaseInsights.Comparison]]? = nil,
            counters: [String: Upstash.Developer.DatabaseInsights.Counters]? = nil,
            anomalies: [String: [Upstash.Developer.InsightAnomaly]]? = nil
        ) {
            self.groups = groups
            self.metrics = metrics
            self.comparisonWindow = comparisonWindow
            self.comparison = comparison
            self.counters = counters
            self.anomalies = anomalies
        }
    }
}

extension Upstash.Developer.DatabaseInsights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comparison: Hashable, Sendable, JSON.Coded {
        public var current: Double?
        public var previous: Double?

        public init(current: Double? = nil, previous: Double? = nil) {
            self.current = current
            self.previous = previous
        }
    }
}

extension Upstash.Developer.DatabaseInsights {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Counters: Hashable, Sendable, JSON.Coded {
        public var total: Double?
        public var lastAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var series: [Upstash.Developer.InsightPoint]?

        public init(total: Double? = nil, lastAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, series: [Upstash.Developer.InsightPoint]? = nil) {
            self.total = total
            self.lastAt = lastAt
            self.series = series
        }
    }
}
