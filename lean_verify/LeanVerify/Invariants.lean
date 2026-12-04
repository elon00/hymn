import LeanVerify.Transitions
namespace LeanVerify
def hymnSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hymnMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
