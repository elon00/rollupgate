-- Grounded in rollupgate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rollupgateUnitCostWei : Nat := 100000
def rollupgateMaxCap : Nat := 10000
def rollupgateDecimals : Nat := 18
inductive RollupgateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
