public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Redis: Redis.Interface, Sendable {
        public protocol Interface {
            var databases: UpstashDeveloperContracts.API.Redis.Databases { get }
            var database: UpstashDeveloperContracts.API.Redis.Database { get }
            var rename: UpstashDeveloperContracts.API.Redis.Rename { get }
            var resetPassword: UpstashDeveloperContracts.API.Redis.ResetPassword { get }
            var enableTls: UpstashDeveloperContracts.API.Redis.EnableTls { get }
            var enableEviction: UpstashDeveloperContracts.API.Redis.EnableEviction { get }
            var disableEviction: UpstashDeveloperContracts.API.Redis.DisableEviction { get }
            var enableAutoupgrade: UpstashDeveloperContracts.API.Redis.EnableAutoupgrade { get }
            var disableAutoupgrade: UpstashDeveloperContracts.API.Redis.DisableAutoupgrade { get }
            var updateBudget: UpstashDeveloperContracts.API.Redis.UpdateBudget { get }
            var updateRegions: UpstashDeveloperContracts.API.Redis.UpdateRegions { get }
            var moveToTeam: UpstashDeveloperContracts.API.Redis.MoveToTeam { get }
            var stats: UpstashDeveloperContracts.API.Redis.Stats { get }
            var traffic: UpstashDeveloperContracts.API.Redis.Traffic { get }
            var insights: UpstashDeveloperContracts.API.Redis.Insights { get }
            var backupAnalysis: UpstashDeveloperContracts.API.Redis.BackupAnalysis { get }
            var listBackup: UpstashDeveloperContracts.API.Redis.ListBackup { get }
            var createBackup: UpstashDeveloperContracts.API.Redis.CreateBackup { get }
            var deleteBackup: UpstashDeveloperContracts.API.Redis.DeleteBackup { get }
            var restoreBackup: UpstashDeveloperContracts.API.Redis.RestoreBackup { get }
            var enableDailybackup: UpstashDeveloperContracts.API.Redis.EnableDailybackup { get }
            var disableDailybackup: UpstashDeveloperContracts.API.Redis.DisableDailybackup { get }
            func changePlan(id: String, _ request: UpstashDeveloperContracts.API.Redis.Request.ChangePlan) async throws(Upstash.Developer.Failure) -> String
        }
    }
}

extension UpstashDeveloperContracts.API.Redis: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Redis.ChangePlan: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except(
            "v2/redis/create-backup/{}",
            "v2/redis/disable-autoupgrade/{}",
            "v2/redis/disable-eviction/{}",
            "v2/redis/enable-autoupgrade/{}",
            "v2/redis/enable-eviction/{}",
            "v2/redis/enable-tls/{}",
            "v2/redis/rename/{}",
            "v2/redis/reset-password/{}",
            "v2/redis/restore-backup/{}",
            "v2/redis/update-regions/{}"
        )
        "v2/redis"
        \.id
        "change-plan"
        HTTP.Body.json(UpstashDeveloperContracts.API.Redis.Request.ChangePlan.self)
    }
}

extension UpstashDeveloperContracts.API.Redis {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Redis.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangePlan: Hashable, Sendable, JSON.Coded {
        public var planName: UpstashDeveloperContracts.API.Redis.Request.ChangePlan.PlanName
        public var databaseId: String?
        public var autoUpgrade: Bool?
        public var prodPackEnabled: Bool?

        public init(planName: UpstashDeveloperContracts.API.Redis.Request.ChangePlan.PlanName, databaseId: String? = nil, autoUpgrade: Bool? = nil, prodPackEnabled: Bool? = nil) {
            self.planName = planName
            self.databaseId = databaseId
            self.autoUpgrade = autoUpgrade
            self.prodPackEnabled = prodPackEnabled
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.Request.ChangePlan.PlanName {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "free": .free
            case "payg": .payg
            case "fixed_250mb": .fixed250Mb
            case "fixed_1gb": .fixed1Gb
            case "fixed_5gb": .fixed5Gb
            case "fixed_10gb": .fixed10Gb
            case "fixed_50gb": .fixed50Gb
            case "fixed_100gb": .fixed100Gb
            case "fixed_500gb": .fixed500Gb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .free: "free"
        case .payg: "payg"
        case .fixed250Mb: "fixed_250mb"
        case .fixed1Gb: "fixed_1gb"
        case .fixed5Gb: "fixed_5gb"
        case .fixed10Gb: "fixed_10gb"
        case .fixed50Gb: "fixed_50gb"
        case .fixed100Gb: "fixed_100gb"
        case .fixed500Gb: "fixed_500gb"
        case .other(let value): value
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.Request.ChangePlan {
    public enum PlanName: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case payg
        case fixed250Mb
        case fixed1Gb
        case fixed5Gb
        case fixed10Gb
        case fixed50Gb
        case fixed100Gb
        case fixed500Gb
        case other(String)
    }
}
