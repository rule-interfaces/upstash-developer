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
    public struct RestoreBackup: RestoreBackup.Interface, Sendable {
        public protocol Interface {
            func update(id: String, _ request: UpstashDeveloperContracts.API.Redis.RestoreBackup.Request.Update) async throws(Upstash.Developer.Failure) -> String
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.RestoreBackup: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Redis.RestoreBackup.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/redis/restore-backup"
        \.id
        HTTP.Body.json(UpstashDeveloperContracts.API.Redis.RestoreBackup.Request.Update.self)
    }
}

extension UpstashDeveloperContracts.API.Redis.RestoreBackup {
    public enum Request {}
}

extension UpstashDeveloperContracts.API.Redis.RestoreBackup.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var backupId: String

        public init(backupId: String) {
            self.backupId = backupId
        }
    }
}
