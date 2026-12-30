#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Single
    import Testing

    extension Allocations {
        @Test func `Single.init(_:)`() {
            Self.record("Single.init(_:)", expected: 0) {
                Benchmark.consume(Single(42))
            }
        }

        @Test func `Single.==(_:_:)`() {
            let lhs = Single(42)
            let rhs = Single(43)
            Self.record("Single.==(_:_:)", expected: 0) {
                Benchmark.consume(lhs == rhs)
            }
        }

        @Test func `Single.hash(into:)`() {
            let single = Single(42)
            Self.record("Single.hash(into:)", expected: 0) {
                var hasher = Hasher()
                single.hash(into: &hasher)
                Benchmark.consume(hasher.finalize())
            }
        }

        @Test func `Single.<(_:_:)`() {
            let lhs = Single(42)
            let rhs = Single(43)
            Self.record("Single.<(_:_:)", expected: 0) {
                Benchmark.consume(lhs < rhs)
            }
        }
    }
#endif
