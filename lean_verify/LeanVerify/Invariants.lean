import LeanVerify.Transitions
namespace LeanVerify
def chronos_temporal_proverSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= chronos_temporal_proverMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
