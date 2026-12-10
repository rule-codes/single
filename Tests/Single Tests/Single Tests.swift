import Single
import Single_Test_Support
import Testing

private func requiresSendable<T: Sendable & ~Copyable & ~Escapable>(_: T.Type) {}

private func requiresBitwiseCopyable<T: BitwiseCopyable>(_: T.Type) {}

enum `Single Tests` {}

extension `Single Tests` {
    @Suite
    struct `Single values preserve storage and element capabilities` {
    }
}

extension `Single Tests`.`Single values preserve storage and element capabilities` {
    @Suite struct `Single values support copyable and noncopyable elements` {}

    @Suite struct `Single conformances follow the element and keep the laws` {}

    @Suite struct `No additional single value edge cases are defined` {}

    @Suite struct `No additional single value integration cases are defined` {}
}

extension `Single Tests`.`Single values preserve storage and element capabilities`.`Single values support copyable and noncopyable elements` {
    @Test
    func `Single stores and exposes a copyable element`() {
        let single = Single(42)
        #expect(single.element == 42)
    }

    @Test
    func `Single permits repeated borrowing of a noncopyable element`() {
        let single = Single(Token(7))

        #expect(single.element.id == 7)
        #expect(single.element.id == 7)
    }

    @Test
    func `Single is copyable when its element is copyable`() {
        let original = Single(42)
        let copy = original
        #expect(original.element == 42)
        #expect(copy.element == 42)
    }
}

extension `Single Tests`.`Single values preserve storage and element capabilities`.`Single conformances follow the element and keep the laws` {
    @Test
    func `Single is sendable and bitwise copyable when its element is`() {
        requiresSendable(Single<Int>.self)
        requiresSendable(Single<Token>.self)
        requiresBitwiseCopyable(Single<Int>.self)
        requiresBitwiseCopyable(Single<Single<Int8>>.self)
    }

    @Test
    func `A single has the layout of its element`() {
        #expect(Single<Int>.Laws.layout())
        #expect(Single<Int8>.Laws.layout())
        #expect(Single<String>.Laws.layout())
        #expect(Single<Single<Double>>.Laws.layout())
        #expect(Single<Token>.Laws.layout())
    }

    @Test
    func `Single equality is the equality of its element`() {
        #expect(Single<Int>.Laws.equality(Single(1), Single(1)))
        #expect(Single<Int>.Laws.equality(Single(1), Single(2)))
        let equal = Single<Token>.Laws.equality(Single(Token(1)), Single(Token(1)))
        let unequal = Single<Token>.Laws.equality(Single(Token(1)), Single(Token(2)))
        #expect(equal)
        #expect(unequal)
        let same = Single(Token(3)) == Single(Token(3))
        #expect(same)
    }

    @Test
    func `Single hashes as its element`() {
        #expect(Single<Int>.Laws.hashing(Single(5)))
        #expect(Single<String>.Laws.hashing(Single("five")))
        let noncopyable = Single<Token>.Laws.hashing(Single(Token(5)))
        #expect(noncopyable)
    }

    @Test
    func `Single order is the order of its element`() {
        for lhs in 0..<3 {
            for rhs in 0..<3 {
                #expect(Single<Int>.Laws.order(Single(lhs), Single(rhs)))
            }
        }
        let ascending = Single<Token>.Laws.order(Single(Token(1)), Single(Token(2)))
        let descending = Single<Token>.Laws.order(Single(Token(2)), Single(Token(1)))
        #expect(ascending)
        #expect(descending)
    }

    @Test
    func `A thrown single is caught with its element`() {
        #expect(Single<Failure>.Laws.failure(Failure(code: 4)))
    }
}

private struct Token: ~Copyable, Sendable {
    let id: Int
    init(_ id: Int) { self.id = id }
}

extension Token: Swift::Equatable {
    static func == (lhs: borrowing Self, rhs: borrowing Self) -> Bool {
        lhs.id == rhs.id
    }
}

extension Token: Swift::Hashable {
    borrowing func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

extension Token: Swift::Comparable {
    static func < (lhs: borrowing Self, rhs: borrowing Self) -> Bool {
        lhs.id < rhs.id
    }
}

private struct Failure: Swift.Error, Equatable {
    let code: Int
}
