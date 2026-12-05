import LeanVerify.Correctness
namespace LeanVerify
def fanx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fanx_gateMint fanx_gateInit 2 (2 * fanx_gateUnitCostWei)).isSome = true := by decide
example : fanx_gateMint { fanx_gateInit with locked := 2 } 1 fanx_gateUnitCostWei = none := by decide
example : fanx_gateAcceptOwner fanx_gateInit 0 = none := by decide
end LeanVerify
