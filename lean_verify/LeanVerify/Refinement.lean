import LeanVerify.Correctness
namespace LeanVerify
def zorilla_repulsion_filterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zorilla_repulsion_filterMint zorilla_repulsion_filterInit 2 (2 * zorilla_repulsion_filterUnitCostWei)).isSome = true := by decide
example : zorilla_repulsion_filterMint { zorilla_repulsion_filterInit with locked := 2 } 1 zorilla_repulsion_filterUnitCostWei = none := by decide
example : zorilla_repulsion_filterAcceptOwner zorilla_repulsion_filterInit 0 = none := by decide
end LeanVerify
