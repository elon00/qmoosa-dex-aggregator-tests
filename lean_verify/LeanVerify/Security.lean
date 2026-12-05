import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_dex_aggregator_tests_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_dex_aggregator_testsMint st amt val = none := by
  simp [qmoosa_dex_aggregator_testsMint, hLock]

theorem qmoosa_dex_aggregator_tests_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_dex_aggregator_testsUnitCostWei) : qmoosa_dex_aggregator_testsMint st amt val = none := by
  unfold qmoosa_dex_aggregator_testsMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_dex_aggregator_tests_zero_owner_rejected (st : ContractState) :
    qmoosa_dex_aggregator_testsAcceptOwner st 0 = none := by
  simp [qmoosa_dex_aggregator_testsAcceptOwner]
end LeanVerify
