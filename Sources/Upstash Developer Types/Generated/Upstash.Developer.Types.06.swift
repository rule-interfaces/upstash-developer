public import JSON
public import JSON_Macros

extension Upstash.Developer {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Backup: Hashable, Sendable, JSON.Coded {
        public var databaseId: String?
        public var customerId: String?
        public var name: String?
        public var backupId: String?
        public var creationTime: Int64?
        public var state: Upstash.Developer.Backup.State?
        public var backupSize: Int64?
        public var analysisState: String?
        public var dailyBackup: Upstash.Developer.Backup.DailyBackup?
        public var hourlyBackup: Upstash.Developer.Backup.HourlyBackup?
        public var internalBackupTag: String?

        public init(
            databaseId: String? = nil,
            customerId: String? = nil,
            name: String? = nil,
            backupId: String? = nil,
            creationTime: Int64? = nil,
            state: Upstash.Developer.Backup.State? = nil,
            backupSize: Int64? = nil,
            analysisState: String? = nil,
            dailyBackup: Upstash.Developer.Backup.DailyBackup? = nil,
            hourlyBackup: Upstash.Developer.Backup.HourlyBackup? = nil,
            internalBackupTag: String? = nil
        ) {
            self.databaseId = databaseId
            self.customerId = customerId
            self.name = name
            self.backupId = backupId
            self.creationTime = creationTime
            self.state = state
            self.backupSize = backupSize
            self.analysisState = analysisState
            self.dailyBackup = dailyBackup
            self.hourlyBackup = hourlyBackup
            self.internalBackupTag = internalBackupTag
        }
    }
}

extension Upstash.Developer.Backup.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.Backup.DailyBackup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.Backup.HourlyBackup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .other(let value): value
        }
    }
}

extension Upstash.Developer.Backup {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case completed
        case failed
        case other(String)
    }
}

extension Upstash.Developer.Backup {
    public enum DailyBackup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}

extension Upstash.Developer.Backup {
    public enum HourlyBackup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case other(String)
    }
}
