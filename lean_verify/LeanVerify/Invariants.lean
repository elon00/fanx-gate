import LeanVerify.Transitions
namespace LeanVerify
def fanx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fanx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
