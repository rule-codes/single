@frozen
public struct Single<Element: ~Copyable & ~Escapable>: ~Copyable, ~Escapable {

    public var element: Element

    @inlinable
    @_lifetime(copy element)
    public init(_ element: consuming Element) {
        self.element = element
    }
}

extension Single: Swift::Copyable where Element: Swift::Copyable & ~Escapable {}

extension Single: Swift::Escapable where Element: Swift::Escapable & ~Copyable {}

extension Single: Swift::Sendable where Element: Swift::Sendable & ~Copyable & ~Escapable {}

extension Single: Swift::BitwiseCopyable where Element: Swift::BitwiseCopyable {}

extension Single: Swift::Error where Element: Swift::Error {}

#if !hasFeature(Embedded)
    extension Single: Swift::Codable where Element: Swift::Codable {}
#endif

extension Single: Swift::Equatable where Element: Swift::Equatable & ~Copyable {

    @inlinable
    public static func == (lhs: borrowing Single, rhs: borrowing Single) -> Bool {
        lhs.element == rhs.element
    }
}

extension Single: Swift::Hashable where Element: Swift::Hashable & ~Copyable {

    @inlinable
    public borrowing func hash(into hasher: inout Hasher) {
        element.hash(into: &hasher)
    }
}

extension Single: Swift::Comparable where Element: Swift::Comparable & ~Copyable {

    @inlinable
    public static func < (lhs: borrowing Single, rhs: borrowing Single) -> Bool {
        lhs.element < rhs.element
    }
}
