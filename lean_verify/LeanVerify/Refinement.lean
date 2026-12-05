import LeanVerify.Correctness
namespace LeanVerify
def zenithxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zenithxMint zenithxInit 2 (2 * zenithxUnitCostWei)).isSome = true := by decide
example : zenithxMint { zenithxInit with locked := 2 } 1 zenithxUnitCostWei = none := by decide
example : zenithxAcceptOwner zenithxInit 0 = none := by decide
end LeanVerify
