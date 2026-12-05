import LeanVerify.Correctness
namespace LeanVerify
def vibexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vibexMint vibexInit 2 (2 * vibexUnitCostWei)).isSome = true := by decide
example : vibexMint { vibexInit with locked := 2 } 1 vibexUnitCostWei = none := by decide
example : vibexAcceptOwner vibexInit 0 = none := by decide
end LeanVerify
