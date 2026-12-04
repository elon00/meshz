import LeanVerify.Correctness
namespace LeanVerify
def meshzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (meshzMint meshzInit 2 (2 * meshzUnitCostWei)).isSome = true := by decide
example : meshzMint { meshzInit with locked := 2 } 1 meshzUnitCostWei = none := by decide
example : meshzAcceptOwner meshzInit 0 = none := by decide
end LeanVerify
