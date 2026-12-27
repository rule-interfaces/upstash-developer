public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrafficRoute: Hashable, Sendable, JSON.Coded {
        public var proxyRegion: String?
        public var memberRegion: String?
        public var httpRequests: Double?
        public var tcpConnectionsOpened: Double?
        public var tcpConnections: Double?
        public var ingressBytes: Double?
        public var egressBytes: Double?
        public var errors: Double?
        public var crossRegion: Bool?

        public init(
            proxyRegion: String? = nil,
            memberRegion: String? = nil,
            httpRequests: Double? = nil,
            tcpConnectionsOpened: Double? = nil,
            tcpConnections: Double? = nil,
            ingressBytes: Double? = nil,
            egressBytes: Double? = nil,
            errors: Double? = nil,
            crossRegion: Bool? = nil
        ) {
            self.proxyRegion = proxyRegion
            self.memberRegion = memberRegion
            self.httpRequests = httpRequests
            self.tcpConnectionsOpened = tcpConnectionsOpened
            self.tcpConnections = tcpConnections
            self.ingressBytes = ingressBytes
            self.egressBytes = egressBytes
            self.errors = errors
            self.crossRegion = crossRegion
        }
    }
}
