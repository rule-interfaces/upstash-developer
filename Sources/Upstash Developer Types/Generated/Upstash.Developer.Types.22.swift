public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TelemetryShare: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var count: Double?
        public var share: Double?

        public init(name: String? = nil, count: Double? = nil, share: Double? = nil) {
            self.name = name
            self.count = count
            self.share = share
        }
    }
}
