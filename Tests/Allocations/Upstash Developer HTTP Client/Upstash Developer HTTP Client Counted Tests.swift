#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Email
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing
    import Upstash_Developer
    import Upstash_Developer_HTTP_Client

    extension Allocations {
        @Test
        func `The vendor's origin`() {
            Self.record("Upstash.Developer.origin", expected: 1) {
                Benchmark.consume(Upstash.Developer.origin)
            }
        }

        @Test
        func `Client with the address and the key`() throws {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let email = try Email.Address("user@example.com")
            let key: Upstash.Developer.Key = "key"
            Self.record("Upstash.Developer.client(email:key:over:)", expected: 19) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Upstash.Developer.client(email: email, key: key, over: network))
                } catch {}
            }
        }
    }
#endif
