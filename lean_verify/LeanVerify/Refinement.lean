import LeanVerify.Correctness
namespace LeanVerify
def rollupgateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rollupgateMint rollupgateInit 2 (2 * rollupgateUnitCostWei)).isSome = true := by decide
example : rollupgateMint { rollupgateInit with locked := 2 } 1 rollupgateUnitCostWei = none := by decide
example : rollupgateAcceptOwner rollupgateInit 0 = none := by decide
end LeanVerify
