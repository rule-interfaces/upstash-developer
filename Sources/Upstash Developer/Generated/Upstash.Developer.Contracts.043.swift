public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Upstash_Developer_Types

extension UpstashDeveloperContracts.API.Qstash {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EnableProdpack: EnableProdpack.Interface, Sendable {
        public protocol Interface {
            func update(id: String) async throws(Upstash.Developer.Failure) -> String
        }
    }
}

extension UpstashDeveloperContracts.API.Qstash.EnableProdpack: HTTP.Interface {}

extension UpstashDeveloperContracts.API.Qstash.EnableProdpack.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/qstash/enable-prodpack"
        \.id
    }
}
