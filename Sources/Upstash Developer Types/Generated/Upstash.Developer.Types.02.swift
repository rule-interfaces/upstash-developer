import Coder_Macros
public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabaseStats: Hashable, Sendable, JSON.Coded {
        public var monitorCount: Upstash.Developer.TimeSeriesData?
        public var dailyNetCommands: Int64?
        public var dailyReadRequests: Int64?
        public var dailyWriteRequests: Int64?
        public var connectionCount: [Upstash.Developer.TimeSeriesData]?
        public var keyspace: [Upstash.Developer.TimeSeriesData]?
        public var throughput: [Upstash.Developer.TimeSeriesData]?
        public var diskusage: [Upstash.Developer.TimeSeriesData]?
        public var latencyP50: [Upstash.Developer.TimeSeriesData]?
        public var latencymean: [Upstash.Developer.TimeSeriesData]?
        @Named("latency_99")
        public var latency99: [Upstash.Developer.TimeSeriesData]?
        public var readLatencyP50: [Upstash.Developer.TimeSeriesData]?
        public var readLatencyMean: [Upstash.Developer.TimeSeriesData]?
        @Named("read_latency_99")
        public var readLatency99: [Upstash.Developer.TimeSeriesData]?
        public var writeLatencyP50: [Upstash.Developer.TimeSeriesData]?
        public var writeLatencyMean: [Upstash.Developer.TimeSeriesData]?
        @Named("write_latency_99")
        public var writeLatency99: [Upstash.Developer.TimeSeriesData]?
        public var hits: [Upstash.Developer.TimeSeriesData]?
        public var misses: [Upstash.Developer.TimeSeriesData]?
        public var read: [Upstash.Developer.TimeSeriesData]?
        public var write: [Upstash.Developer.TimeSeriesData]?
        public var dailyrequests: [Upstash.Developer.TimeSeriesData]?
        public var days: [String]?
        public var dailybilling: [Upstash.Developer.TimeSeriesData]?
        public var dailybandwidth: Int64?
        public var bandwidths: [Upstash.Developer.TimeSeriesData]?
        public var totalMonthlyBandwidth: Int64?
        public var totalMonthlyRequests: Int64?
        public var totalMonthlyReadRequests: Int64?
        public var totalMonthlyWriteRequests: Int64?
        public var totalMonthlyScriptRequests: Int64?
        public var queueOptimized: Bool?
        public var totalMonthlyStorage: Int64?
        public var currentStorage: Int64?
        public var totalMonthlyBilling: Double?
        public var restConnCount: [Upstash.Developer.TimeSeriesData]?
        public var latencyP90: [Upstash.Developer.TimeSeriesData]?
        public var commandLatencyP50: [Upstash.Developer.TimeSeriesData]?
        @Named("command_latency_99")
        public var commandLatency99: [Upstash.Developer.TimeSeriesData]?
        @Named("wait_latency_99")
        public var waitLatency99: [Upstash.Developer.TimeSeriesData]?
        @Named("disk_load_latency_99")
        public var diskLoadLatency99: [Upstash.Developer.TimeSeriesData]?
        public var diskLoads: [Upstash.Developer.TimeSeriesData]?
        public var luaLatencyP50: [Upstash.Developer.TimeSeriesData]?
        @Named("lua_latency_99")
        public var luaLatency99: [Upstash.Developer.TimeSeriesData]?
        public var luaScripts: [Upstash.Developer.LuaScriptStat]?
        public var luaScriptCount: Double?
        public var slowCommands: [Upstash.Developer.SlowCommandStat]?
        public var aclUserLogins: [Upstash.Developer.DatabaseStats.AclUserLogins]?
        public var commandCounts: [Upstash.Developer.CommandCount]?

        public init(
            monitorCount: Upstash.Developer.TimeSeriesData? = nil,
            dailyNetCommands: Int64? = nil,
            dailyReadRequests: Int64? = nil,
            dailyWriteRequests: Int64? = nil,
            connectionCount: [Upstash.Developer.TimeSeriesData]? = nil,
            keyspace: [Upstash.Developer.TimeSeriesData]? = nil,
            throughput: [Upstash.Developer.TimeSeriesData]? = nil,
            diskusage: [Upstash.Developer.TimeSeriesData]? = nil,
            latencyP50: [Upstash.Developer.TimeSeriesData]? = nil,
            latencymean: [Upstash.Developer.TimeSeriesData]? = nil,
            latency99: [Upstash.Developer.TimeSeriesData]? = nil,
            readLatencyP50: [Upstash.Developer.TimeSeriesData]? = nil,
            readLatencyMean: [Upstash.Developer.TimeSeriesData]? = nil,
            readLatency99: [Upstash.Developer.TimeSeriesData]? = nil,
            writeLatencyP50: [Upstash.Developer.TimeSeriesData]? = nil,
            writeLatencyMean: [Upstash.Developer.TimeSeriesData]? = nil,
            writeLatency99: [Upstash.Developer.TimeSeriesData]? = nil,
            hits: [Upstash.Developer.TimeSeriesData]? = nil,
            misses: [Upstash.Developer.TimeSeriesData]? = nil,
            read: [Upstash.Developer.TimeSeriesData]? = nil,
            write: [Upstash.Developer.TimeSeriesData]? = nil,
            dailyrequests: [Upstash.Developer.TimeSeriesData]? = nil,
            days: [String]? = nil,
            dailybilling: [Upstash.Developer.TimeSeriesData]? = nil,
            dailybandwidth: Int64? = nil,
            bandwidths: [Upstash.Developer.TimeSeriesData]? = nil,
            totalMonthlyBandwidth: Int64? = nil,
            totalMonthlyRequests: Int64? = nil,
            totalMonthlyReadRequests: Int64? = nil,
            totalMonthlyWriteRequests: Int64? = nil,
            totalMonthlyScriptRequests: Int64? = nil,
            queueOptimized: Bool? = nil,
            totalMonthlyStorage: Int64? = nil,
            currentStorage: Int64? = nil,
            totalMonthlyBilling: Double? = nil,
            restConnCount: [Upstash.Developer.TimeSeriesData]? = nil,
            latencyP90: [Upstash.Developer.TimeSeriesData]? = nil,
            commandLatencyP50: [Upstash.Developer.TimeSeriesData]? = nil,
            commandLatency99: [Upstash.Developer.TimeSeriesData]? = nil,
            waitLatency99: [Upstash.Developer.TimeSeriesData]? = nil,
            diskLoadLatency99: [Upstash.Developer.TimeSeriesData]? = nil,
            diskLoads: [Upstash.Developer.TimeSeriesData]? = nil,
            luaLatencyP50: [Upstash.Developer.TimeSeriesData]? = nil,
            luaLatency99: [Upstash.Developer.TimeSeriesData]? = nil,
            luaScripts: [Upstash.Developer.LuaScriptStat]? = nil,
            luaScriptCount: Double? = nil,
            slowCommands: [Upstash.Developer.SlowCommandStat]? = nil,
            aclUserLogins: [Upstash.Developer.DatabaseStats.AclUserLogins]? = nil,
            commandCounts: [Upstash.Developer.CommandCount]? = nil
        ) {
            self.monitorCount = monitorCount
            self.dailyNetCommands = dailyNetCommands
            self.dailyReadRequests = dailyReadRequests
            self.dailyWriteRequests = dailyWriteRequests
            self.connectionCount = connectionCount
            self.keyspace = keyspace
            self.throughput = throughput
            self.diskusage = diskusage
            self.latencyP50 = latencyP50
            self.latencymean = latencymean
            self.latency99 = latency99
            self.readLatencyP50 = readLatencyP50
            self.readLatencyMean = readLatencyMean
            self.readLatency99 = readLatency99
            self.writeLatencyP50 = writeLatencyP50
            self.writeLatencyMean = writeLatencyMean
            self.writeLatency99 = writeLatency99
            self.hits = hits
            self.misses = misses
            self.read = read
            self.write = write
            self.dailyrequests = dailyrequests
            self.days = days
            self.dailybilling = dailybilling
            self.dailybandwidth = dailybandwidth
            self.bandwidths = bandwidths
            self.totalMonthlyBandwidth = totalMonthlyBandwidth
            self.totalMonthlyRequests = totalMonthlyRequests
            self.totalMonthlyReadRequests = totalMonthlyReadRequests
            self.totalMonthlyWriteRequests = totalMonthlyWriteRequests
            self.totalMonthlyScriptRequests = totalMonthlyScriptRequests
            self.queueOptimized = queueOptimized
            self.totalMonthlyStorage = totalMonthlyStorage
            self.currentStorage = currentStorage
            self.totalMonthlyBilling = totalMonthlyBilling
            self.restConnCount = restConnCount
            self.latencyP90 = latencyP90
            self.commandLatencyP50 = commandLatencyP50
            self.commandLatency99 = commandLatency99
            self.waitLatency99 = waitLatency99
            self.diskLoadLatency99 = diskLoadLatency99
            self.diskLoads = diskLoads
            self.luaLatencyP50 = luaLatencyP50
            self.luaLatency99 = luaLatency99
            self.luaScripts = luaScripts
            self.luaScriptCount = luaScriptCount
            self.slowCommands = slowCommands
            self.aclUserLogins = aclUserLogins
            self.commandCounts = commandCounts
        }
    }
}

extension Upstash.Developer.DatabaseStats {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AclUserLogins: Hashable, Sendable, JSON.Coded {
        public var username: String?
        public var logins: Double?

        public init(username: String? = nil, logins: Double? = nil) {
            self.username = username
            self.logins = logins
        }
    }
}
