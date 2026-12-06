import LeanVerify.Transitions
namespace LeanVerify
def zorilla_repulsion_filterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zorilla_repulsion_filterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
