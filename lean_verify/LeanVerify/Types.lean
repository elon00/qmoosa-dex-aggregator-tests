-- Grounded in qmoosa-dex-aggregator-tests (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_dex_aggregator_testsUnitCostWei : Nat := 100000
def qmoosa_dex_aggregator_testsMaxCap : Nat := 10000
def qmoosa_dex_aggregator_testsDecimals : Nat := 18
inductive QmoosaDexAggregatorTestsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
