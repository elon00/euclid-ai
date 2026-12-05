import LeanVerify.Invariants
namespace LeanVerify
theorem euclid_ai_curve_price_nonzero (supply : Nat) :
    euclid_aiCurvePrice supply > 0 := by
  unfold euclid_aiCurvePrice euclid_aiInitialPrice
  omega

theorem euclid_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : euclid_aiDisburse st caller amt = none := by
  simp [euclid_aiDisburse, hAuth]

theorem euclid_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : euclid_aiDisburse st caller amt = none := by
  unfold euclid_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
