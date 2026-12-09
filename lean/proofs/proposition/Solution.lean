-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.ArithUnits.GolovanovBareDrazinEqualities
import D5.S3.ArithUnits.RakicTheorem213RingExtension

open D5.S3.ArithUnits

private theorem rakic213UpstreamGroupInverse {R : Type*} [Ring R] (x y : R) :
    RakicTheorem213RingExtension.GroupInv x y ↔ rakic213GroupInverse x y := by
  unfold RakicTheorem213RingExtension.GroupInv GolovanovBareDrazinEqualities.FD
    rakic213GroupInverse
  constructor
  · rintro ⟨hInner, hOuter, hCommute, _⟩
    exact ⟨hInner, hOuter, hCommute⟩
  · rintro ⟨hInner, hOuter, hCommute⟩
    exact ⟨hInner, hOuter, hCommute, ⟨1, by rw [pow_one, hInner, sub_self]⟩⟩

theorem wishpool_solution : wishpool_target_prop := by
  intro R _ a b aInv bInv ha hb
  simpa only [rakic213UpstreamGroupInverse, RakicTheorem213RingExtension.MinusOrder,
    rakic213MinusLE] using
    (RakicTheorem213RingExtension.result a aInv b bInv
      ((rakic213UpstreamGroupInverse a aInv).mpr ha)
      ((rakic213UpstreamGroupInverse b bInv).mpr hb))
