-- Grounded in fanx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fanx_gateUnitCostWei : Nat := 100000
def fanx_gateMaxCap : Nat := 10000
def fanx_gateDecimals : Nat := 18
inductive FanxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
