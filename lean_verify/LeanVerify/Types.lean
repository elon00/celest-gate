-- Grounded in celest-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def celest_gateUnitCostWei : Nat := 100000
def celest_gateMaxCap : Nat := 10000
def celest_gateDecimals : Nat := 18
inductive CelestGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
