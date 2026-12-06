import LeanVerify.Security
namespace LeanVerify
theorem zorilla_repulsion_filter_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : zorilla_repulsion_filterMint st amt val = some st') :
    st'.totalSupply <= zorilla_repulsion_filterMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold zorilla_repulsion_filterMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem zorilla_repulsion_filter_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : zorilla_repulsion_filterMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold zorilla_repulsion_filterMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
