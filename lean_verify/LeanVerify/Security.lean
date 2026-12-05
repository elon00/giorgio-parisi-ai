import LeanVerify.Invariants
namespace LeanVerify
theorem giorgio_parisi_ai_curve_price_nonzero (supply : Nat) :
    giorgio_parisi_aiCurvePrice supply > 0 := by
  unfold giorgio_parisi_aiCurvePrice giorgio_parisi_aiInitialPrice
  omega

theorem giorgio_parisi_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : giorgio_parisi_aiDisburse st caller amt = none := by
  simp [giorgio_parisi_aiDisburse, hAuth]

theorem giorgio_parisi_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : giorgio_parisi_aiDisburse st caller amt = none := by
  unfold giorgio_parisi_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
