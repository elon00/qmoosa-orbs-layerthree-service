import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_orbs_layerthree_serviceSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_orbs_layerthree_serviceMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
