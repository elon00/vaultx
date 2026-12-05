import LeanVerify.Correctness
namespace LeanVerify
def vaultxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vaultxMint vaultxInit 2 (2 * vaultxUnitCostWei)).isSome = true := by decide
example : vaultxMint { vaultxInit with locked := 2 } 1 vaultxUnitCostWei = none := by decide
example : vaultxAcceptOwner vaultxInit 0 = none := by decide
end LeanVerify
