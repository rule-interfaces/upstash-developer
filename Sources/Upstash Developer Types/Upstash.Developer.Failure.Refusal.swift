import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON
public import Upstash

extension Upstash.Developer.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Upstash.Developer.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Upstash.Developer.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Upstash.Developer.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var reason: String?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                reason = try String.coder.parse(content.span)
            } catch {
                reason = nil
            }
        }
        input.content = nil
        return .refused(input.status, reason: reason)
    }

    public func serialize(_ output: Upstash.Developer.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard let reason else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try String.coder.serialize(reason, into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Upstash.Developer.Failure.Refusal: Swift.Equatable {}
extension Upstash.Developer.Failure.Refusal: Swift.Hashable {}
