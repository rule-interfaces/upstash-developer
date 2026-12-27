public import HTTP
public import HTTP_Router_Interface
public import Interface

extension UpstashDeveloperContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vector: Vector.Interface, Sendable {
        public protocol Interface {
            var index: UpstashDeveloperContracts.API.Vector.Index { get }
        }
    }
}

extension UpstashDeveloperContracts.API.Vector: HTTP.Interface {}
