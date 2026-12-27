public import HTTP
public import HTTP_Router_Interface
public import Interface

extension UpstashDeveloperContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Qstash: Qstash.Interface, Sendable {
        public protocol Interface {
            var users: UpstashDeveloperContracts.API.Qstash.Users { get }
            var user: UpstashDeveloperContracts.API.Qstash.User { get }
            var rotateToken: UpstashDeveloperContracts.API.Qstash.RotateToken { get }
            var nextToken: UpstashDeveloperContracts.API.Qstash.NextToken { get }
            var rollToken: UpstashDeveloperContracts.API.Qstash.RollToken { get }
            var setPlan: UpstashDeveloperContracts.API.Qstash.SetPlan { get }
            var stats: UpstashDeveloperContracts.API.Qstash.Stats { get }
            var ipv4: UpstashDeveloperContracts.API.Qstash.Ipv4 { get }
            var moveToTeam: UpstashDeveloperContracts.API.Qstash.MoveToTeam { get }
            var updateBudget: UpstashDeveloperContracts.API.Qstash.UpdateBudget { get }
            var enableProdpack: UpstashDeveloperContracts.API.Qstash.EnableProdpack { get }
            var disableProdpack: UpstashDeveloperContracts.API.Qstash.DisableProdpack { get }
        }
    }
}

extension UpstashDeveloperContracts.API.Qstash: HTTP.Interface {}
