import LeanVerify.Correctness
namespace LeanVerify
def deviceslash_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (deviceslash_lensMint deviceslash_lensInit 2 (2 * deviceslash_lensUnitCostWei)).isSome = true := by decide
example : deviceslash_lensMint { deviceslash_lensInit with locked := 2 } 1 deviceslash_lensUnitCostWei = none := by decide
example : deviceslash_lensAcceptOwner deviceslash_lensInit 0 = none := by decide
end LeanVerify
