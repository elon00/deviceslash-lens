import LeanVerify.Invariants
namespace LeanVerify
theorem deviceslash_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : deviceslash_lensMint st amt val = none := by
  simp [deviceslash_lensMint, hLock]

theorem deviceslash_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * deviceslash_lensUnitCostWei) : deviceslash_lensMint st amt val = none := by
  unfold deviceslash_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem deviceslash_lens_zero_owner_rejected (st : ContractState) :
    deviceslash_lensAcceptOwner st 0 = none := by
  simp [deviceslash_lensAcceptOwner]
end LeanVerify
