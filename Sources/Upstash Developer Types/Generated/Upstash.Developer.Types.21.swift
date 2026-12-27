public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientNetwork: Hashable, Sendable, JSON.Coded {
        public var prefix: String?
        public var entryRegion: String?
        public var provider: String?
        public var region: String?
        public var count: Double?
        public var weight: Double?
        public var share: Double?
        public var idleSeconds: Double?

        public init(
            prefix: String? = nil,
            entryRegion: String? = nil,
            provider: String? = nil,
            region: String? = nil,
            count: Double? = nil,
            weight: Double? = nil,
            share: Double? = nil,
            idleSeconds: Double? = nil
        ) {
            self.prefix = prefix
            self.entryRegion = entryRegion
            self.provider = provider
            self.region = region
            self.count = count
            self.weight = weight
            self.share = share
            self.idleSeconds = idleSeconds
        }
    }
}
