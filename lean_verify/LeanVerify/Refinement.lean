import LeanVerify.Correctness
namespace LeanVerify
def electxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (electxMint electxInit 2 (2 * electxUnitCostWei)).isSome = true := by decide
example : electxMint { electxInit with locked := 2 } 1 electxUnitCostWei = none := by decide
example : electxAcceptOwner electxInit 0 = none := by decide
end LeanVerify
