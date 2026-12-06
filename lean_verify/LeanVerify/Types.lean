-- Grounded in zorilla-repulsion-filter (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zorilla_repulsion_filterUnitCostWei : Nat := 100000
def zorilla_repulsion_filterMaxCap : Nat := 10000
def zorilla_repulsion_filterDecimals : Nat := 18
inductive ZorillaRepulsionFilterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
