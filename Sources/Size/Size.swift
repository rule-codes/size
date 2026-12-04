public import Magnitude
public import Ordinal
public import Vector

public struct Size<let N: Int, Scalar: Magnitude::Scalar> {
    public let dimensions: Vector<N, Magnitude<Scalar>>

    public init(dimensions: Vector<N, Magnitude<Scalar>>) {
        self.dimensions = dimensions
    }
}

extension Size: Equatable {}
extension Size: Hashable where Scalar: Hashable {}
extension Size: Sendable where Scalar: Sendable {}

#if !hasFeature(Embedded)
    extension Size: Decodable where Scalar: Decodable {

        public init(from decoder: any Decoder) throws {
            self.init(dimensions: try Vector(from: decoder))
        }

    }

    extension Size: Encodable where Scalar: Encodable {
        public func encode(to encoder: any Encoder) throws {
            try dimensions.encode(to: encoder)
        }
    }
#endif

extension Size {

    public var values: Vector<N, Scalar> { Vector(self) }

    public static var zero: Self { Self(repeating: .zero) }
}

extension Size {
    public init(validating values: Vector<N, Scalar>) throws(Magnitude<Scalar>.Error) {
        let dimensions: InlineArray<N, Magnitude<Scalar>> = try InlineArray {
            (index: Int) throws(Magnitude<Scalar>.Error) in try Magnitude(validating: values.components[index])
        }
        self.init(dimensions: Vector(dimensions))
    }

    public init(repeating dimension: Magnitude<Scalar>) {
        self.init(dimensions: Vector(repeating: dimension))
    }
}

extension Vector where Scalar: Magnitude::Scalar {

    public init(_ size: Size<N, Scalar>) {
        self.init(size.dimensions.map({ $0.value }).components)
    }
}

extension Size {
    public subscript(index: Ordinal) -> Magnitude<Scalar> { dimensions.components[index] }
}

extension Size where N == 1 {
    public init(length: Magnitude<Scalar>) {
        self.init(dimensions: Vector(x: length))
    }

    public init(length: Scalar) throws(Magnitude<Scalar>.Error) {
        self.init(length: try Magnitude(validating: length))
    }

    public var length: Magnitude<Scalar> { dimensions[0] }
}

extension Size where N == 2 {
    public init(width: Magnitude<Scalar>, height: Magnitude<Scalar>) {
        self.init(dimensions: Vector(x: width, y: height))
    }

    public init(width: Scalar, height: Scalar) throws(Magnitude<Scalar>.Error) {
        self.init(
            width: try Magnitude(validating: width),
            height: try Magnitude(validating: height)
        )
    }

    public var width: Magnitude<Scalar> { dimensions[0] }
    public var height: Magnitude<Scalar> { dimensions[1] }
}

extension Size where N == 3 {
    public init(width: Magnitude<Scalar>, height: Magnitude<Scalar>, depth: Magnitude<Scalar>) {
        self.init(dimensions: Vector(x: width, y: height, z: depth))
    }

    public init(width: Scalar, height: Scalar, depth: Scalar) throws(Magnitude<Scalar>.Error) {
        self.init(
            width: try Magnitude(validating: width),
            height: try Magnitude(validating: height),
            depth: try Magnitude(validating: depth)
        )
    }

    public var width: Magnitude<Scalar> { dimensions[0] }
    public var height: Magnitude<Scalar> { dimensions[1] }
    public var depth: Magnitude<Scalar> { dimensions[2] }
}

extension Size {
    @available(*, deprecated, renamed: "Magnitude.Error")
    public typealias Error = Magnitude<Scalar>.Error
}
