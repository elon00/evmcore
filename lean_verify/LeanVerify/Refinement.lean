import LeanVerify.Correctness
namespace LeanVerify
def evmcoreInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (evmcoreMint evmcoreInit 2 (2 * evmcoreUnitCostWei)).isSome = true := by decide
example : evmcoreMint { evmcoreInit with locked := 2 } 1 evmcoreUnitCostWei = none := by decide
example : evmcoreAcceptOwner evmcoreInit 0 = none := by decide
end LeanVerify
