-- Grounded in qmoosa-orbs-layerthree-service (contracts/OrbsLayer3Adapter.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def qmoosa_orbs_layerthree_serviceUnitCostWei : Nat := 100000
def qmoosa_orbs_layerthree_serviceMaxCap : Nat := 10000
def qmoosa_orbs_layerthree_serviceDecimals : Nat := 18
inductive QmoosaOrbsLayerthreeServiceErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
