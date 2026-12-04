import LeanVerify.Security
namespace LeanVerify
theorem qmoosa_orbs_layerthree_service_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : qmoosa_orbs_layerthree_serviceMint st amt val = some st') :
    st'.totalSupply <= qmoosa_orbs_layerthree_serviceMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold qmoosa_orbs_layerthree_serviceMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem qmoosa_orbs_layerthree_service_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : qmoosa_orbs_layerthree_serviceMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold qmoosa_orbs_layerthree_serviceMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
