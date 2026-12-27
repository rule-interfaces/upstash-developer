import Coder_Macros
public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VectorStats: Hashable, Sendable, JSON.Coded {
        public var pendingIndexCount: Int64?
        public var currentVectorCount: Int64?
        public var dailyQueryCount: Int64?
        public var dailyUpdateCount: Int64?
        public var monthlyQueryCount: Int64?
        public var monthlyUpdateCount: Int64?
        public var monthlyBandwidthUsage: Int64?
        public var storageUsage: Int64?
        public var monthlyCost: Double?
        public var dailyUpdateRequests: [Upstash.Developer.TimeSeriesData]?
        public var dailyQueryRequests: [Upstash.Developer.TimeSeriesData]?
        public var dailyBandwidths: [Upstash.Developer.TimeSeriesData]?
        public var days: [String]?
        public var queryThroughput: [Upstash.Developer.TimeSeriesData]?
        public var updateThroughput: [Upstash.Developer.TimeSeriesData]?
        public var queryLatencyMean: [Upstash.Developer.TimeSeriesData]?
        @Named("query_latency_99")
        public var queryLatency99: [Upstash.Developer.TimeSeriesData]?
        public var updateLatencyMean: [Upstash.Developer.TimeSeriesData]?
        @Named("update_latency_99")
        public var updateLatency99: [Upstash.Developer.TimeSeriesData]?
        public var embedsLatencyMean: [Upstash.Developer.TimeSeriesData]?
        @Named("embeds_latency_99")
        public var embedsLatency99: [Upstash.Developer.TimeSeriesData]?
        public var vectorCount: [Upstash.Developer.TimeSeriesData]?
        public var dataSize: [Upstash.Developer.TimeSeriesData]?
        public var dailyRerankCount: Int64?
        public var monthlyRerankCount: Int64?
        public var dailyRerankRequests: [Upstash.Developer.TimeSeriesData]?
        public var rerankLatencyMean: [Upstash.Developer.TimeSeriesData]?
        @Named("rerank_latency_99")
        public var rerankLatency99: [Upstash.Developer.TimeSeriesData]?

        public init(
            pendingIndexCount: Int64? = nil,
            currentVectorCount: Int64? = nil,
            dailyQueryCount: Int64? = nil,
            dailyUpdateCount: Int64? = nil,
            monthlyQueryCount: Int64? = nil,
            monthlyUpdateCount: Int64? = nil,
            monthlyBandwidthUsage: Int64? = nil,
            storageUsage: Int64? = nil,
            monthlyCost: Double? = nil,
            dailyUpdateRequests: [Upstash.Developer.TimeSeriesData]? = nil,
            dailyQueryRequests: [Upstash.Developer.TimeSeriesData]? = nil,
            dailyBandwidths: [Upstash.Developer.TimeSeriesData]? = nil,
            days: [String]? = nil,
            queryThroughput: [Upstash.Developer.TimeSeriesData]? = nil,
            updateThroughput: [Upstash.Developer.TimeSeriesData]? = nil,
            queryLatencyMean: [Upstash.Developer.TimeSeriesData]? = nil,
            queryLatency99: [Upstash.Developer.TimeSeriesData]? = nil,
            updateLatencyMean: [Upstash.Developer.TimeSeriesData]? = nil,
            updateLatency99: [Upstash.Developer.TimeSeriesData]? = nil,
            embedsLatencyMean: [Upstash.Developer.TimeSeriesData]? = nil,
            embedsLatency99: [Upstash.Developer.TimeSeriesData]? = nil,
            vectorCount: [Upstash.Developer.TimeSeriesData]? = nil,
            dataSize: [Upstash.Developer.TimeSeriesData]? = nil,
            dailyRerankCount: Int64? = nil,
            monthlyRerankCount: Int64? = nil,
            dailyRerankRequests: [Upstash.Developer.TimeSeriesData]? = nil,
            rerankLatencyMean: [Upstash.Developer.TimeSeriesData]? = nil,
            rerankLatency99: [Upstash.Developer.TimeSeriesData]? = nil
        ) {
            self.pendingIndexCount = pendingIndexCount
            self.currentVectorCount = currentVectorCount
            self.dailyQueryCount = dailyQueryCount
            self.dailyUpdateCount = dailyUpdateCount
            self.monthlyQueryCount = monthlyQueryCount
            self.monthlyUpdateCount = monthlyUpdateCount
            self.monthlyBandwidthUsage = monthlyBandwidthUsage
            self.storageUsage = storageUsage
            self.monthlyCost = monthlyCost
            self.dailyUpdateRequests = dailyUpdateRequests
            self.dailyQueryRequests = dailyQueryRequests
            self.dailyBandwidths = dailyBandwidths
            self.days = days
            self.queryThroughput = queryThroughput
            self.updateThroughput = updateThroughput
            self.queryLatencyMean = queryLatencyMean
            self.queryLatency99 = queryLatency99
            self.updateLatencyMean = updateLatencyMean
            self.updateLatency99 = updateLatency99
            self.embedsLatencyMean = embedsLatencyMean
            self.embedsLatency99 = embedsLatency99
            self.vectorCount = vectorCount
            self.dataSize = dataSize
            self.dailyRerankCount = dailyRerankCount
            self.monthlyRerankCount = monthlyRerankCount
            self.dailyRerankRequests = dailyRerankRequests
            self.rerankLatencyMean = rerankLatencyMean
            self.rerankLatency99 = rerankLatency99
        }
    }
}
