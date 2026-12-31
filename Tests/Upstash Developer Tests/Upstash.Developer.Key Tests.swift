import Testing
import Upstash_Developer

@Suite struct `Upstash.Developer.Key Tests` {}

extension `Upstash.Developer.Key Tests` {
    @Test
    func `a key is read from its text and written as it`() {
        let text = Swift::String("key")

        #expect(Upstash.Developer.Key(text).description == text)
    }
}
