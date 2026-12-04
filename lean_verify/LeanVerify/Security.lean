import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_orbs_layerthree_service_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_orbs_layerthree_serviceMint st amt val = none := by
  simp [qmoosa_orbs_layerthree_serviceMint, hLock]

theorem qmoosa_orbs_layerthree_service_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_orbs_layerthree_serviceUnitCostWei) : qmoosa_orbs_layerthree_serviceMint st amt val = none := by
  unfold qmoosa_orbs_layerthree_serviceMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_orbs_layerthree_service_zero_owner_rejected (st : ContractState) :
    qmoosa_orbs_layerthree_serviceAcceptOwner st 0 = none := by
  simp [qmoosa_orbs_layerthree_serviceAcceptOwner]
end LeanVerify
