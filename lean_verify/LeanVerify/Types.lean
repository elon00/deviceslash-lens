-- Grounded in deviceslash-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def deviceslash_lensUnitCostWei : Nat := 100000
def deviceslash_lensMaxCap : Nat := 10000
def deviceslash_lensDecimals : Nat := 18
inductive DeviceslashLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
