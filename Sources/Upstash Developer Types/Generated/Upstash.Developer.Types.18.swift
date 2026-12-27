public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LuaScriptStat: Hashable, Sendable, JSON.Coded {
        public var sha: String?
        public var scriptName: String?
        public var count: Double?
        public var failures: Double?
        public var timeouts: Double?
        public var memoryLimits: Double?
        public var commandCount: Double?
        public var avgDurationNs: Double?
        public var maxDurationNs: Double?
        public var avgLuaDurationNs: Double?
        public var avgCommandDurationNs: Double?
        public var avgAllocatedBytes: Double?
        public var maxAllocatedBytes: Double?

        public init(
            sha: String? = nil,
            scriptName: String? = nil,
            count: Double? = nil,
            failures: Double? = nil,
            timeouts: Double? = nil,
            memoryLimits: Double? = nil,
            commandCount: Double? = nil,
            avgDurationNs: Double? = nil,
            maxDurationNs: Double? = nil,
            avgLuaDurationNs: Double? = nil,
            avgCommandDurationNs: Double? = nil,
            avgAllocatedBytes: Double? = nil,
            maxAllocatedBytes: Double? = nil
        ) {
            self.sha = sha
            self.scriptName = scriptName
            self.count = count
            self.failures = failures
            self.timeouts = timeouts
            self.memoryLimits = memoryLimits
            self.commandCount = commandCount
            self.avgDurationNs = avgDurationNs
            self.maxDurationNs = maxDurationNs
            self.avgLuaDurationNs = avgLuaDurationNs
            self.avgCommandDurationNs = avgCommandDurationNs
            self.avgAllocatedBytes = avgAllocatedBytes
            self.maxAllocatedBytes = maxAllocatedBytes
        }
    }
}
