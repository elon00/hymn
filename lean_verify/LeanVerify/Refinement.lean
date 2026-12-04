import LeanVerify.Correctness
namespace LeanVerify
def hymnInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hymnMint hymnInit 2 (2 * hymnUnitCostWei)).isSome = true := by decide
example : hymnMint { hymnInit with locked := 2 } 1 hymnUnitCostWei = none := by decide
example : hymnAcceptOwner hymnInit 0 = none := by decide
end LeanVerify
