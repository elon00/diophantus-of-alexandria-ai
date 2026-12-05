import LeanVerify.Invariants
namespace LeanVerify
theorem diophantus_of_alexandria_ai_curve_price_nonzero (supply : Nat) :
    diophantus_of_alexandria_aiCurvePrice supply > 0 := by
  unfold diophantus_of_alexandria_aiCurvePrice diophantus_of_alexandria_aiInitialPrice
  omega

theorem diophantus_of_alexandria_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : diophantus_of_alexandria_aiDisburse st caller amt = none := by
  simp [diophantus_of_alexandria_aiDisburse, hAuth]

theorem diophantus_of_alexandria_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : diophantus_of_alexandria_aiDisburse st caller amt = none := by
  unfold diophantus_of_alexandria_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
