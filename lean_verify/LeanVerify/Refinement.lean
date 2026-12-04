import LeanVerify.Correctness
namespace LeanVerify
def millxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (millxMint millxInit 2 (2 * millxUnitCostWei)).isSome = true := by decide
example : millxMint { millxInit with locked := 2 } 1 millxUnitCostWei = none := by decide
example : millxAcceptOwner millxInit 0 = none := by decide
end LeanVerify
