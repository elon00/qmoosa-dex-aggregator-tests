import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_dex_aggregator_testsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_dex_aggregator_testsMint qmoosa_dex_aggregator_testsInit 2 (2 * qmoosa_dex_aggregator_testsUnitCostWei)).isSome = true := by decide
example : qmoosa_dex_aggregator_testsMint { qmoosa_dex_aggregator_testsInit with locked := 2 } 1 qmoosa_dex_aggregator_testsUnitCostWei = none := by decide
example : qmoosa_dex_aggregator_testsAcceptOwner qmoosa_dex_aggregator_testsInit 0 = none := by decide
end LeanVerify
