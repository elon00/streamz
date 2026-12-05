import LeanVerify.Correctness
namespace LeanVerify
def streamzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (streamzMint streamzInit 2 (2 * streamzUnitCostWei)).isSome = true := by decide
example : streamzMint { streamzInit with locked := 2 } 1 streamzUnitCostWei = none := by decide
example : streamzAcceptOwner streamzInit 0 = none := by decide
end LeanVerify
