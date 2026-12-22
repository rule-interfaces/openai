import Byte
import IETF_RFC_8259

extension OpenAI {
    public enum Decode {}
}

extension OpenAI.Decode {
    static func parse(_ bytes: Swift.Span<UInt8>) throws(Error) -> IETF.RFC.`8259`.Value {
        try bytes.bytes { bytes throws(Error) -> IETF.RFC.`8259`.Value in
            do throws(IETF.RFC.`8259`.Error) {
                return try IETF.RFC.`8259`.Decode.parse(bytes)
            } catch {
                throw .json(error)
            }
        }
    }
}
