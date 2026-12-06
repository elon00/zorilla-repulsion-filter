import LeanVerify.Invariants
namespace LeanVerify
theorem zorilla_repulsion_filter_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zorilla_repulsion_filterMint st amt val = none := by
  simp [zorilla_repulsion_filterMint, hLock]

theorem zorilla_repulsion_filter_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zorilla_repulsion_filterUnitCostWei) : zorilla_repulsion_filterMint st amt val = none := by
  unfold zorilla_repulsion_filterMint
  simp [Nat.not_le_of_lt hUnder]

theorem zorilla_repulsion_filter_zero_owner_rejected (st : ContractState) :
    zorilla_repulsion_filterAcceptOwner st 0 = none := by
  simp [zorilla_repulsion_filterAcceptOwner]
end LeanVerify
