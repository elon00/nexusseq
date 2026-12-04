import LeanVerify.Correctness
namespace LeanVerify
def nexusseqInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nexusseqMint nexusseqInit 2 (2 * nexusseqUnitCostWei)).isSome = true := by decide
example : nexusseqMint { nexusseqInit with locked := 2 } 1 nexusseqUnitCostWei = none := by decide
example : nexusseqAcceptOwner nexusseqInit 0 = none := by decide
end LeanVerify
