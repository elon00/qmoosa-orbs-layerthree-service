import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_orbs_layerthree_serviceInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_orbs_layerthree_serviceMint qmoosa_orbs_layerthree_serviceInit 2 (2 * qmoosa_orbs_layerthree_serviceUnitCostWei)).isSome = true := by decide
example : qmoosa_orbs_layerthree_serviceMint { qmoosa_orbs_layerthree_serviceInit with locked := 2 } 1 qmoosa_orbs_layerthree_serviceUnitCostWei = none := by decide
example : qmoosa_orbs_layerthree_serviceAcceptOwner qmoosa_orbs_layerthree_serviceInit 0 = none := by decide
end LeanVerify
