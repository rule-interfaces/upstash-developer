public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Redis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BackupAnalysis: BackupAnalysis.Interface, Sendable {
        public protocol Interface {
            func get(id: String, backupid: String) async throws(Upstash.Developer.Failure) -> Upstash.Developer.BackupAnalysis
            func update(id: String, backupid: String) async throws(Upstash.Developer.Failure) -> UpstashDeveloperContracts.API.Redis.BackupAnalysis.Reply.Update
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.BackupAnalysis: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Redis.BackupAnalysis.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/redis/backup-analysis"
        \.id
        \.backupid
    }
}

extension UpstashDeveloperContracts.API.Redis.BackupAnalysis.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/redis/backup-analysis"
        \.id
        \.backupid
    }
}

extension UpstashDeveloperContracts.API.Redis.BackupAnalysis {
    public enum Reply {}
}

extension UpstashDeveloperContracts.API.Redis.BackupAnalysis.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var analysisState: String?

        public init(analysisState: String? = nil) {
            self.analysisState = analysisState
        }
    }
}
