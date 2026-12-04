import LeanVerify.Correctness
namespace LeanVerify
def fraterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fraterMint fraterInit 2 (2 * fraterUnitCostWei)).isSome = true := by decide
example : fraterMint { fraterInit with locked := 2 } 1 fraterUnitCostWei = none := by decide
example : fraterAcceptOwner fraterInit 0 = none := by decide
end LeanVerify
