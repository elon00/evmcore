import LeanVerify.Transitions
namespace LeanVerify
def evmcoreSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= evmcoreMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
