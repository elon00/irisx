import LeanVerify.Correctness
namespace LeanVerify
def irisxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (irisxMint irisxInit 2 (2 * irisxUnitCostWei)).isSome = true := by decide
example : irisxMint { irisxInit with locked := 2 } 1 irisxUnitCostWei = none := by decide
example : irisxAcceptOwner irisxInit 0 = none := by decide
end LeanVerify
