public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightAnomaly: Hashable, Sendable, JSON.Coded {
        public var start: String?
        public var end: String?
        public var peak: String?
        public var peakValue: Double?
        public var baseline: Double?
        public var change: Double?

        public init(start: String? = nil, end: String? = nil, peak: String? = nil, peakValue: Double? = nil, baseline: Double? = nil, change: Double? = nil) {
            self.start = start
            self.end = end
            self.peak = peak
            self.peakValue = peakValue
            self.baseline = baseline
            self.change = change
        }
    }
}
