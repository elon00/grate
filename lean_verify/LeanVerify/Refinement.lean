import LeanVerify.Correctness
namespace LeanVerify
def grateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (grateMint grateInit 2 (2 * grateUnitCostWei)).isSome = true := by decide
example : grateMint { grateInit with locked := 2 } 1 grateUnitCostWei = none := by decide
example : grateAcceptOwner grateInit 0 = none := by decide
end LeanVerify
