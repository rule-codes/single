public import Single

extension Single where Element: ~Copyable & ~Escapable {

    @frozen
    public enum Laws {}
}

extension Single.Laws where Element: ~Copyable {

    @inlinable
    public static func layout() -> Bool {
        MemoryLayout<Single<Element>>.size == MemoryLayout<Element>.size
            && MemoryLayout<Single<Element>>.stride == MemoryLayout<Element>.stride
            && MemoryLayout<Single<Element>>.alignment == MemoryLayout<Element>.alignment
    }
}

extension Single.Laws where Element: Equatable & ~Copyable {

    @inlinable
    public static func equality(_ lhs: borrowing Single<Element>, _ rhs: borrowing Single<Element>) -> Bool {
        (lhs == rhs) == (lhs.element == rhs.element)
    }
}

extension Single.Laws where Element: Hashable & ~Copyable {

    @inlinable
    public static func hashing(_ single: borrowing Single<Element>) -> Bool {
        var wrapped = Hasher()
        single.hash(into: &wrapped)
        var bare = Hasher()
        single.element.hash(into: &bare)
        return wrapped.finalize() == bare.finalize()
    }
}

extension Single.Laws where Element: Comparable & ~Copyable {

    @inlinable
    public static func order(_ lhs: borrowing Single<Element>, _ rhs: borrowing Single<Element>) -> Bool {
        (lhs < rhs) == (lhs.element < rhs.element)
    }
}

extension Single.Laws where Element: Swift.Error & Equatable {

    @inlinable
    public static func failure(_ element: Element) -> Bool {
        let thrown: any Swift.Error = Single(element)
        guard let caught = thrown as? Single<Element> else { return false }
        return caught.element == element
    }
}
