public import Upstash_Developer_Types

extension Upstash.Developer.Path.Qstash {
    public struct EnableProdpack: Sendable {
        package let contract: UpstashDeveloperContracts.API
    }
}

extension Upstash.Developer.Path.Qstash {
    public var enableProdpack: Upstash.Developer.Path.Qstash.EnableProdpack { .init(contract: contract) }
}
