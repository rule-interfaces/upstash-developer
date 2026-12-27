public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Redis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ListBackup: ListBackup.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(Upstash.Developer.Failure) -> [Upstash.Developer.Backup]
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.ListBackup: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Redis.ListBackup.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/redis/list-backup"
        \.id
    }
}
