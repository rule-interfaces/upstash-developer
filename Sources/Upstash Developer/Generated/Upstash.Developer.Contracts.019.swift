public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Redis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeleteBackup: DeleteBackup.Interface, Sendable {
        public protocol Interface {
            func delete(id: String, backupId: String) async throws(Upstash.Developer.Failure) -> String
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.DeleteBackup: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Redis.DeleteBackup.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/redis/delete-backup"
        \.id
        \.backupId
    }
}
