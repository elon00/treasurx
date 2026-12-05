import LeanVerify.Correctness
namespace LeanVerify
def treasurxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (treasurxMint treasurxInit 2 (2 * treasurxUnitCostWei)).isSome = true := by decide
example : treasurxMint { treasurxInit with locked := 2 } 1 treasurxUnitCostWei = none := by decide
example : treasurxAcceptOwner treasurxInit 0 = none := by decide
end LeanVerify
