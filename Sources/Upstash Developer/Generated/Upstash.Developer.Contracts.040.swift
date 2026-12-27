public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Qstash {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ipv4: Ipv4.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Upstash.Developer.Failure) -> [String]
        }
    }
}

extension UpstashDeveloperContracts.API.Qstash.Ipv4: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Qstash.Ipv4.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/qstash/ipv4"
    }
}
