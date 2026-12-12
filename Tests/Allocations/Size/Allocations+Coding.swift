#if (os(macOS) || os(Linux)) && !DEBUG
    extension Allocations {
        struct Sink: Encoder, SingleValueEncodingContainer, UnkeyedEncodingContainer {
            struct Keyed<Key: CodingKey>: KeyedEncodingContainerProtocol {
                var codingPath: [any CodingKey] { [] }
                mutating func encodeNil(forKey _: Key) {}
                mutating func encode<T: Encodable>(_: T, forKey _: Key) {}
                mutating func nestedContainer<Nested: CodingKey>(
                    keyedBy _: Nested.Type,
                    forKey _: Key
                ) -> KeyedEncodingContainer<Nested> {
                    KeyedEncodingContainer(Keyed<Nested>())
                }
                mutating func nestedUnkeyedContainer(forKey _: Key) -> any UnkeyedEncodingContainer { Sink() }
                mutating func superEncoder() -> any Encoder { Sink() }
                mutating func superEncoder(forKey _: Key) -> any Encoder { Sink() }
            }

            var codingPath: [any CodingKey] { [] }
            var userInfo: [CodingUserInfoKey: Any] { [:] }
            var count: Swift.Int { 0 }

            func container<Key: CodingKey>(keyedBy _: Key.Type) -> KeyedEncodingContainer<Key> {
                KeyedEncodingContainer(Keyed<Key>())
            }
            func unkeyedContainer() -> any UnkeyedEncodingContainer { self }
            func singleValueContainer() -> any SingleValueEncodingContainer { self }

            mutating func encodeNil() {}
            mutating func encode(_: Swift.Bool) {}
            mutating func encode(_: Swift.String) {}
            mutating func encode(_: Swift.Double) {}
            mutating func encode(_: Swift.Float) {}
            mutating func encode(_: Swift.Int) {}
            mutating func encode(_: Swift.Int8) {}
            mutating func encode(_: Swift.Int16) {}
            mutating func encode(_: Swift.Int32) {}
            mutating func encode(_: Swift.Int64) {}
            mutating func encode(_: Swift.UInt) {}
            mutating func encode(_: Swift.UInt8) {}
            mutating func encode(_: Swift.UInt16) {}
            mutating func encode(_: Swift.UInt32) {}
            mutating func encode(_: Swift.UInt64) {}
            mutating func encode<T: Encodable>(_: T) {}
            mutating func nestedContainer<Nested: CodingKey>(keyedBy _: Nested.Type) -> KeyedEncodingContainer<Nested> {
                KeyedEncodingContainer(Keyed<Nested>())
            }
            mutating func nestedUnkeyedContainer() -> any UnkeyedEncodingContainer { self }
            mutating func superEncoder() -> any Encoder { self }
        }

        struct Source: Decoder, SingleValueDecodingContainer {
            enum Refusal: Swift.Error { case unsupported }

            struct Keyed<Key: CodingKey>: KeyedDecodingContainerProtocol {
                let value: Swift.Double
                var codingPath: [any CodingKey] { [] }
                var allKeys: [Key] { [] }
                func contains(_: Key) -> Swift.Bool { true }
                func decodeNil(forKey _: Key) -> Swift.Bool { false }
                func decode<T: Decodable>(_: T.Type, forKey _: Key) throws -> T { try T(from: Source(value: value)) }
                func nestedContainer<Nested: CodingKey>(
                    keyedBy _: Nested.Type,
                    forKey _: Key
                ) -> KeyedDecodingContainer<Nested> {
                    KeyedDecodingContainer(Keyed<Nested>(value: value))
                }
                func nestedUnkeyedContainer(forKey _: Key) -> any UnkeyedDecodingContainer {
                    Elements(value: value, limit: 2)
                }
                func superDecoder() -> any Decoder { Source(value: value) }
                func superDecoder(forKey _: Key) -> any Decoder { Source(value: value) }
            }

            struct Elements: UnkeyedDecodingContainer {
                let value: Swift.Double
                let limit: Swift.Int
                var currentIndex: Swift.Int = 0

                var codingPath: [any CodingKey] { [] }
                var count: Swift.Int? { limit }
                var isAtEnd: Swift.Bool { currentIndex >= limit }

                mutating func decodeNil() -> Swift.Bool { false }
                mutating func decode<T: Decodable>(_: T.Type) throws -> T {
                    currentIndex += 1
                    return try T(from: Source(value: value, count: limit))
                }
                mutating func nestedContainer<Nested: CodingKey>(
                    keyedBy _: Nested.Type
                ) -> KeyedDecodingContainer<Nested> {
                    currentIndex += 1
                    return KeyedDecodingContainer(Keyed<Nested>(value: value))
                }
                mutating func nestedUnkeyedContainer() -> any UnkeyedDecodingContainer {
                    currentIndex += 1
                    return Elements(value: value, limit: limit)
                }
                mutating func superDecoder() -> any Decoder { Source(value: value, count: limit) }
            }

            let value: Swift.Double
            var count: Swift.Int = 2

            var codingPath: [any CodingKey] { [] }
            var userInfo: [CodingUserInfoKey: Any] { [:] }

            func container<Key: CodingKey>(keyedBy _: Key.Type) -> KeyedDecodingContainer<Key> {
                KeyedDecodingContainer(Keyed<Key>(value: value))
            }
            func unkeyedContainer() -> any UnkeyedDecodingContainer { Elements(value: value, limit: count) }
            func singleValueContainer() -> any SingleValueDecodingContainer { self }

            func decodeNil() -> Swift.Bool { false }
            func decode(_: Swift.Bool.Type) -> Swift.Bool { value != 0 }
            func decode(_: Swift.String.Type) throws(Refusal) -> Swift.String { throw .unsupported }
            func decode(_: Swift.Double.Type) -> Swift.Double { value }
            func decode(_: Swift.Float.Type) -> Swift.Float { Swift.Float(value) }
            func decode(_: Swift.Int.Type) -> Swift.Int { Swift.Int(value) }
            func decode(_: Swift.Int8.Type) -> Swift.Int8 { Swift.Int8(value) }
            func decode(_: Swift.Int16.Type) -> Swift.Int16 { Swift.Int16(value) }
            func decode(_: Swift.Int32.Type) -> Swift.Int32 { Swift.Int32(value) }
            func decode(_: Swift.Int64.Type) -> Swift.Int64 { Swift.Int64(value) }
            func decode(_: Swift.UInt.Type) -> Swift.UInt { Swift.UInt(value) }
            func decode(_: Swift.UInt8.Type) -> Swift.UInt8 { Swift.UInt8(value) }
            func decode(_: Swift.UInt16.Type) -> Swift.UInt16 { Swift.UInt16(value) }
            func decode(_: Swift.UInt32.Type) -> Swift.UInt32 { Swift.UInt32(value) }
            func decode(_: Swift.UInt64.Type) -> Swift.UInt64 { Swift.UInt64(value) }
            func decode<T: Decodable>(_: T.Type) throws -> T { try T(from: self) }
        }
    }
#endif
