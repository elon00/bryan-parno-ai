import LeanVerify.Invariants
namespace LeanVerify
theorem bryan_parno_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bryan_parno_aiMint st amt val = none := by
  simp [bryan_parno_aiMint, hLock]

theorem bryan_parno_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bryan_parno_aiUnitCostWei) : bryan_parno_aiMint st amt val = none := by
  unfold bryan_parno_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bryan_parno_ai_zero_owner_rejected (st : ContractState) :
    bryan_parno_aiAcceptOwner st 0 = none := by
  simp [bryan_parno_aiAcceptOwner]
end LeanVerify
