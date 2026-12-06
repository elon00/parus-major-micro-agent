import LeanVerify.Transitions
namespace LeanVerify
def parus_major_micro_agentSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= parus_major_micro_agentMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
