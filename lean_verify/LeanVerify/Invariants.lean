import LeanVerify.Transitions
namespace LeanVerify
def honeypotx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= honeypotx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
