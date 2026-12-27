public import HTTP
public import HTTP_Router_Interface
public import Interface

extension UpstashDeveloperContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var redis: UpstashDeveloperContracts.API.Redis { get }
            var teams: UpstashDeveloperContracts.API.Teams { get }
            var auditlogs: UpstashDeveloperContracts.API.Auditlogs { get }
            var team: UpstashDeveloperContracts.API.Team { get }
            var vector: UpstashDeveloperContracts.API.Vector { get }
            var search: UpstashDeveloperContracts.API.Search { get }
            var qstash: UpstashDeveloperContracts.API.Qstash { get }
        }
    }
}

extension UpstashDeveloperContracts.API: HTTP.Interface {}
