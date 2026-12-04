import LeanVerify.Invariants
namespace LeanVerify
theorem treasurx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : treasurxMint st amt val = none := by
  simp [treasurxMint, hLock]

theorem treasurx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * treasurxUnitCostWei) : treasurxMint st amt val = none := by
  unfold treasurxMint
  simp [Nat.not_le_of_lt hUnder]

theorem treasurx_zero_owner_rejected (st : ContractState) :
    treasurxAcceptOwner st 0 = none := by
  simp [treasurxAcceptOwner]
end LeanVerify
