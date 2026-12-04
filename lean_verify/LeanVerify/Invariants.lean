import LeanVerify.Transitions
namespace LeanVerify
def streamzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= streamzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
