-- Grounded in treasurx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def treasurxUnitCostWei : Nat := 100000
def treasurxMaxCap : Nat := 10000
def treasurxDecimals : Nat := 18
inductive TreasurxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
