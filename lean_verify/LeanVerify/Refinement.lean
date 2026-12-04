import LeanVerify.Correctness
namespace LeanVerify
def raidenxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (raidenxMint raidenxInit 2 (2 * raidenxUnitCostWei)).isSome = true := by decide
example : raidenxMint { raidenxInit with locked := 2 } 1 raidenxUnitCostWei = none := by decide
example : raidenxAcceptOwner raidenxInit 0 = none := by decide
end LeanVerify
