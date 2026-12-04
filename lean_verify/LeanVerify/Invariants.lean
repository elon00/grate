import LeanVerify.Transitions
namespace LeanVerify
def grateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= grateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
