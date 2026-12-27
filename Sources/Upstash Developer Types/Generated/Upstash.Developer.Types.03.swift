public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseTraffic: Hashable, Sendable, JSON.Coded {
        public var period: String?
        public var databaseRegion: String?
        public var clientNetworkWindow: String?
        public var clientNetworks: [Upstash.Developer.ClientNetwork]?
        public var clientNetworkEvictions: Double?
        public var telemetryWindow: String?
        public var telemetry: Upstash.Developer.DatabaseTraffic.Telemetry?
        public var routesWindow: String?
        public var routes: [Upstash.Developer.TrafficRoute]?
        public var entryRegions: [Upstash.Developer.DatabaseTraffic.EntryRegions]?
        public var crossRegionShare: Double?
        public var commands: Upstash.Developer.DatabaseTraffic.Commands?

        public init(
            period: String? = nil,
            databaseRegion: String? = nil,
            clientNetworkWindow: String? = nil,
            clientNetworks: [Upstash.Developer.ClientNetwork]? = nil,
            clientNetworkEvictions: Double? = nil,
            telemetryWindow: String? = nil,
            telemetry: Upstash.Developer.DatabaseTraffic.Telemetry? = nil,
            routesWindow: String? = nil,
            routes: [Upstash.Developer.TrafficRoute]? = nil,
            entryRegions: [Upstash.Developer.DatabaseTraffic.EntryRegions]? = nil,
            crossRegionShare: Double? = nil,
            commands: Upstash.Developer.DatabaseTraffic.Commands? = nil
        ) {
            self.period = period
            self.databaseRegion = databaseRegion
            self.clientNetworkWindow = clientNetworkWindow
            self.clientNetworks = clientNetworks
            self.clientNetworkEvictions = clientNetworkEvictions
            self.telemetryWindow = telemetryWindow
            self.telemetry = telemetry
            self.routesWindow = routesWindow
            self.routes = routes
            self.entryRegions = entryRegions
            self.crossRegionShare = crossRegionShare
            self.commands = commands
        }
    }
}

extension Upstash.Developer.DatabaseTraffic.Telemetry {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Retries: Hashable, Sendable, JSON.Coded {
        public var requests: Double?
        public var retried: Double?
        public var rate: Double?

        public init(requests: Double? = nil, retried: Double? = nil, rate: Double? = nil) {
            self.requests = requests
            self.retried = retried
            self.rate = rate
        }
    }
}

extension Upstash.Developer.DatabaseTraffic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Telemetry: Hashable, Sendable, JSON.Coded {
        public var sdks: [Upstash.Developer.TelemetryShare]?
        public var platforms: [Upstash.Developer.TelemetryShare]?
        public var runtimes: [Upstash.Developer.TelemetryShare]?
        public var retries: Upstash.Developer.DatabaseTraffic.Telemetry.Retries?

        public init(
            sdks: [Upstash.Developer.TelemetryShare]? = nil,
            platforms: [Upstash.Developer.TelemetryShare]? = nil,
            runtimes: [Upstash.Developer.TelemetryShare]? = nil,
            retries: Upstash.Developer.DatabaseTraffic.Telemetry.Retries? = nil
        ) {
            self.sdks = sdks
            self.platforms = platforms
            self.runtimes = runtimes
            self.retries = retries
        }
    }
}

extension Upstash.Developer.DatabaseTraffic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EntryRegions: Hashable, Sendable, JSON.Coded {
        public var region: String?
        public var share: Double?

        public init(region: String? = nil, share: Double? = nil) {
            self.region = region
            self.share = share
        }
    }
}

extension Upstash.Developer.DatabaseTraffic {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commands: Hashable, Sendable, JSON.Coded {
        public var restCommands: Double?
        public var scriptCommands: Double?

        public init(restCommands: Double? = nil, scriptCommands: Double? = nil) {
            self.restCommands = restCommands
            self.scriptCommands = scriptCommands
        }
    }
}
