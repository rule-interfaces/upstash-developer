public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalStats: Hashable, Sendable, JSON.Coded {
        public var recordCount: Int64?
        public var request: Int64?
        public var bandwidth: Int64?
        public var storage: Int64?
        public var billing: Double?
        public var rerankCount: Int64?

        public init(recordCount: Int64? = nil, request: Int64? = nil, bandwidth: Int64? = nil, storage: Int64? = nil, billing: Double? = nil, rerankCount: Int64? = nil) {
            self.recordCount = recordCount
            self.request = request
            self.bandwidth = bandwidth
            self.storage = storage
            self.billing = billing
            self.rerankCount = rerankCount
        }
    }
}
