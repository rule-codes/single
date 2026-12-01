# single

Use this package when you need a one-element container that adds nothing but a named wrapper around a value, including a noncopyable or nonescapable one. Start from `Single<Element>`. When there are no elements, use `Empty<Element>` from swift-empty; for two, use swift-pair; for any fixed number of copyable elements, use swift-product.
