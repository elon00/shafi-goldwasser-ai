import LeanVerify.Invariants
namespace LeanVerify
theorem shafi_goldwasser_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : shafi_goldwasser_aiMint st amt val = none := by
  simp [shafi_goldwasser_aiMint, hLock]

theorem shafi_goldwasser_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * shafi_goldwasser_aiUnitCostWei) : shafi_goldwasser_aiMint st amt val = none := by
  unfold shafi_goldwasser_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem shafi_goldwasser_ai_zero_owner_rejected (st : ContractState) :
    shafi_goldwasser_aiAcceptOwner st 0 = none := by
  simp [shafi_goldwasser_aiAcceptOwner]
end LeanVerify
