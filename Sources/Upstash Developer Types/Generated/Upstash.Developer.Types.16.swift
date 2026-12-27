public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QStashStats: Hashable, Sendable, JSON.Coded {
        public var days: [String]?
        public var dailyRequests: [Upstash.Developer.QStashStats.DailyRequests]?
        public var dailyBillings: [Upstash.Developer.TimeSeriesData]?
        public var dailyBandwidths: [Upstash.Developer.TimeSeriesData]?
        public var dailyUsed: [Upstash.Developer.TimeSeriesData]?
        public var dailyUsedWorkflow: [Upstash.Developer.TimeSeriesData]?
        public var dailyQstashMessages: [Upstash.Developer.TimeSeriesWithId]?
        public var dailyWorkflowMessages: [Upstash.Developer.TimeSeriesWithId]?
        public var dlqMessageCount: Int64?
        public var dailyBandwidthUsed: [Upstash.Developer.TimeSeriesData]?
        public var totalMonthlyBilling: Double?

        public init(
            days: [String]? = nil,
            dailyRequests: [Upstash.Developer.QStashStats.DailyRequests]? = nil,
            dailyBillings: [Upstash.Developer.TimeSeriesData]? = nil,
            dailyBandwidths: [Upstash.Developer.TimeSeriesData]? = nil,
            dailyUsed: [Upstash.Developer.TimeSeriesData]? = nil,
            dailyUsedWorkflow: [Upstash.Developer.TimeSeriesData]? = nil,
            dailyQstashMessages: [Upstash.Developer.TimeSeriesWithId]? = nil,
            dailyWorkflowMessages: [Upstash.Developer.TimeSeriesWithId]? = nil,
            dlqMessageCount: Int64? = nil,
            dailyBandwidthUsed: [Upstash.Developer.TimeSeriesData]? = nil,
            totalMonthlyBilling: Double? = nil
        ) {
            self.days = days
            self.dailyRequests = dailyRequests
            self.dailyBillings = dailyBillings
            self.dailyBandwidths = dailyBandwidths
            self.dailyUsed = dailyUsed
            self.dailyUsedWorkflow = dailyUsedWorkflow
            self.dailyQstashMessages = dailyQstashMessages
            self.dailyWorkflowMessages = dailyWorkflowMessages
            self.dlqMessageCount = dlqMessageCount
            self.dailyBandwidthUsed = dailyBandwidthUsed
            self.totalMonthlyBilling = totalMonthlyBilling
        }
    }
}

extension Upstash.Developer.QStashStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DailyRequests: Hashable, Sendable, JSON.Coded {
        public var x: String?
        public var y: Double?
        public var workflowMessage: Int64?
        public var workflowRun: Int64?

        public init(x: String? = nil, y: Double? = nil, workflowMessage: Int64? = nil, workflowRun: Int64? = nil) {
            self.x = x
            self.y = y
            self.workflowMessage = workflowMessage
            self.workflowRun = workflowRun
        }
    }
}
