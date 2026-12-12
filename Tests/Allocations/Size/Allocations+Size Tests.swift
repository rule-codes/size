#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Size
    import Testing

    extension Allocations {
        @Test
        func `Size counted by hand`() throws {
            let one = try Size<1, Swift.Double>(length: 5)
            let two = try Size<2, Swift.Double>(width: 640, height: 480)
            let three = try Size<3, Swift.Double>(width: 2, height: 3, depth: 4)
            let dimension = try Magnitude<Swift.Double>(validating: 3)
            let dimensions = Vector<2, Magnitude<Swift.Double>>(x: dimension, y: dimension)
            let values = Vector<2, Swift.Double>(x: 640, y: 480)
            Self.record("Size.init(dimensions:)", expected: 0) {
                Benchmark.consume(Size(dimensions: dimensions))
            }
            Self.record("Size.init(repeating:)", expected: 0) {
                Benchmark.consume(Size<3, Swift.Double>(repeating: dimension))
            }
            Self.record("Size.init(validating:)", expected: 0) {
                do { Benchmark.consume(try Size(validating: values)) } catch {}
            }
            Self.record("Size.subscript(_:)", expected: 0) {
                Benchmark.consume(two[1])
            }
            Self.record("Size.values", expected: 0) {
                Benchmark.consume(two.values)
            }
            Self.record("Size.zero", expected: 0) {
                Benchmark.consume(Size<2, Swift.Double>.zero)
            }
            Self.record("Size.init(length:)", expected: 0) {
                Benchmark.consume(Size<1, Swift.Double>(length: dimension))
                do { Benchmark.consume(try Size<1, Swift.Double>(length: 5)) } catch {}
            }
            Self.record("Size.length", expected: 0) {
                Benchmark.consume(one.length)
            }
            Self.record("Size.init(width:height:)", expected: 0) {
                Benchmark.consume(Size<2, Swift.Double>(width: dimension, height: dimension))
                do { Benchmark.consume(try Size<2, Swift.Double>(width: 640, height: 480)) } catch {}
            }
            Self.record("Size.init(width:height:depth:)", expected: 0) {
                Benchmark.consume(Size<3, Swift.Double>(width: dimension, height: dimension, depth: dimension))
                do { Benchmark.consume(try Size<3, Swift.Double>(width: 2, height: 3, depth: 4)) } catch {}
            }
            Self.record("Size.width", expected: 0) {
                Benchmark.consume(two.width)
                Benchmark.consume(three.width)
            }
            Self.record("Size.height", expected: 0) {
                Benchmark.consume(two.height)
                Benchmark.consume(three.height)
            }
            Self.record("Size.depth", expected: 0) {
                Benchmark.consume(three.depth)
            }
            Self.record("Vector.init(_:)", expected: 0) {
                Benchmark.consume(Vector<2, Swift.Double>(two))
            }
            Self.record("Size.encode(to:)", expected: 0) {
                do { try two.encode(to: Sink()) } catch {}
            }
            Self.record("Size.init(from:)", expected: 0) {
                do { Benchmark.consume(try Size<2, Swift.Double>(from: Source(value: 7))) } catch {}
            }
        }
    }
#endif
