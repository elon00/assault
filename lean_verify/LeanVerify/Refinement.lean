import LeanVerify.Correctness
namespace LeanVerify
def assaultInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (assaultMint assaultInit 2 (2 * assaultUnitCostWei)).isSome = true := by decide
example : assaultMint { assaultInit with locked := 2 } 1 assaultUnitCostWei = none := by decide
example : assaultAcceptOwner assaultInit 0 = none := by decide
end LeanVerify
