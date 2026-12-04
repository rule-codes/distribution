public enum Distribution: Sendable, Hashable {

    case fill

    case space(Space)
}

extension Distribution {

    @available(*, deprecated, message: "rewrite: space(.between)")
    @inlinable
    public static var spaceBetween: Self { .space(.between) }

    @available(*, deprecated, message: "rewrite: space(.around)")
    @inlinable
    public static var spaceAround: Self { .space(.around) }

    @available(*, deprecated, message: "rewrite: space(.evenly)")
    @inlinable
    public static var spaceEvenly: Self { .space(.evenly) }
}

#if !hasFeature(Embedded)
    extension Distribution: Swift::Codable {}
#endif

extension Distribution: Swift::CaseIterable {

    public static var allCases: [Distribution] {
        [.fill, .space(.between), .space(.around), .space(.evenly)]
    }
}
