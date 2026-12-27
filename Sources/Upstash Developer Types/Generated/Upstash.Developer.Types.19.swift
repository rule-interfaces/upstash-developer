public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlowCommandStat: Hashable, Sendable, JSON.Coded {
        public var command: String?
        public var count: Double?
        public var maxMs: Double?

        public init(command: String? = nil, count: Double? = nil, maxMs: Double? = nil) {
            self.command = command
            self.count = count
            self.maxMs = maxMs
        }
    }
}
