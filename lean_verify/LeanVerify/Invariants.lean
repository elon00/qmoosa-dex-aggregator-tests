import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_dex_aggregator_testsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_dex_aggregator_testsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
