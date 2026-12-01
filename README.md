# size

Use this package when you need the extent of something along N axes and every extent must be a nonnegative, finite amount: the width and height of an image, the dimensions of a box. Start from `Size<N, Scalar>`. If an offset can be negative, use swift-displacement instead. If you need the extent placed at a position, use swift-orthotope, which is built on this package.

## Laws

- Every dimension is a validated `Magnitude<Scalar>`: never negative, never NaN or infinite, and `-0.0` is stored as `+0.0`. Every path from raw scalars applies this check: `Size.init(validating:)`, the throwing `length`, `width`/`height` and `width`/`height`/`depth` initialisers, and decoding. Building a size from `Magnitude<Scalar>` values does not validate a second time.
- A size is encoded exactly as its `Vector<N, Scalar>` of values: a flat, unkeyed array of N scalars, in dimension order. Decoding fails if the element count is not N, if any element is null, or if any element fails magnitude validation.
- Equality and hashing compare dimensions position by position. Width 2 and height 3 is not the same size as width 3 and height 2.
- `Size<0, Scalar>` has no dimensions. Validating any zero-length vector succeeds and gives `Size<0, Scalar>.zero`, which encodes as `[]`.
