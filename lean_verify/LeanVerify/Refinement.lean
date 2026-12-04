import LeanVerify.Correctness
namespace LeanVerify
def hyperxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hyperxMint hyperxInit 2 (2 * hyperxUnitCostWei)).isSome = true := by decide
example : hyperxMint { hyperxInit with locked := 2 } 1 hyperxUnitCostWei = none := by decide
example : hyperxAcceptOwner hyperxInit 0 = none := by decide
end LeanVerify
