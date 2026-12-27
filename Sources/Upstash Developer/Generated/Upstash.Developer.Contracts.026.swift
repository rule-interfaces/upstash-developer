public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auditlogs: Auditlogs.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Upstash.Developer.Failure) -> [Upstash.Developer.AuditLog]
        }
    }
}

extension UpstashDeveloperContracts.API.Auditlogs: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Auditlogs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auditlogs"
    }
}
