import LeanVerify.Invariants
namespace LeanVerify
theorem alessandro_volta_ai_curve_price_nonzero (supply : Nat) :
    alessandro_volta_aiCurvePrice supply > 0 := by
  unfold alessandro_volta_aiCurvePrice alessandro_volta_aiInitialPrice
  omega

theorem alessandro_volta_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : alessandro_volta_aiDisburse st caller amt = none := by
  simp [alessandro_volta_aiDisburse, hAuth]

theorem alessandro_volta_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : alessandro_volta_aiDisburse st caller amt = none := by
  unfold alessandro_volta_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
