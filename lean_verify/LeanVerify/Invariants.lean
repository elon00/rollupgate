import LeanVerify.Transitions
namespace LeanVerify
def rollupgateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rollupgateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
