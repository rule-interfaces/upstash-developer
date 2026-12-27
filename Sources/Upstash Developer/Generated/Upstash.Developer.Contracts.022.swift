public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Redis {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DisableDailybackup: DisableDailybackup.Interface, Sendable {
        public protocol Interface {
            func update(id: String) async throws(Upstash.Developer.Failure) -> String
        }
    }
}

extension UpstashDeveloperContracts.API.Redis.DisableDailybackup: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Redis.DisableDailybackup.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/redis/disable-dailybackup"
        \.id
    }
}
